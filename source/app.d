import std.stdio;
import std.range;
import std.utf;
import std.conv;

struct Utf8Stream {
    string data;
    size_t index;

    @property bool empty() const {
        return index >= data.length;
    }

    @property dchar front() {
      size_t temp = index;
      return data.decodeFront(temp);
    }

    void popFront() {
        decodeFront(data, index); // advances index
    }

    @property dchar pop() {
      return decodeFront(data, index);
    }
}


void main() {
  auto stream = "D 🧡 Unicode";
  while(!stream.empty) {
    dchar c = decodeFront(stream); 
    writefln("%8x : %c", c, c);
  }

  auto code = Utf8Stream("Olà 💡");
  while(!code.empty) {
    dchar c = code.pop;
    writeln(c);
    if(c == cast(dchar)'💡') writeln(":lightbulb:");
  }

  auto vide = Utf8Stream("☠️");
  while(!vide.empty) {
    writeln(vide.pop);
  }
}
