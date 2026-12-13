Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177270;
	b=xpfJkEiJXybppyd3U4PyAivU9Q5S+eKow9XJfnyHNhdNypIhQkkYYM9P3NsEgDE/qHcR
	 qXPs2IRW9pvCZGhUpV2JvxKPJLsVQ0ncXzqwicUYNvzLbpuwrj4vbg8AYHeatB6IV92go
	 wqRG9Tb2wEkafS0YEhdm7MA6+WIKwYzQioxnWDsaySLZebDMC/a2yqoeC707h6lXCvI25
	 F86WZEc+LwKdJuwYVrBG3XeiniVgiLUztAdLA+6VMrjGMiWurAqub9xy95nNZL/cqdWkq
	 QsVtJnOqyUvOpEFVtYmGOzwXRCQxus6ln2iOrJ81ocTkiqcwC1f+5H8iTBFAKkuceDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=94Cpx8Mva7RPLWuwNhsShZOHhjDwFfmqK2im+6LLziA=;
	b=PsBuTzxELKcXtZH2wg2Rei2qoW0SvwGpx0LhLW8zD3EoHoUnTCf9X2E9xfw9Q1zYz380
	 MLjENP6HLAYwu4YZ/DRXw3UC5YvwfvxEiBoT/h9IN9HppUUIyLqp8eBftyR0H7bHodaF3
	 dygKqz5EYTnTuFVuhOIXHmpIb60sQLHhWHUwWv14GZuN6ImJPd+XnMASF+Kqx4vOML4FI
	 Yt1hoymqK5eNdnnR8Vft3Xgbt29FW/nr/F5X90j+iCzVSumkZ5cHf01cQLsTUGaQ4k+GX
	 7tawaLxjvCZjIH6mA7/IPRYdncaRCOoWiOn43dSDVyHl3lrhH+1D9vG8KseyFLUHFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0raHT5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8040606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0raHT5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8AF1F00936;
	Sun, 13 Dec 2026 15:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177269;
	bh=94Cpx8Mva7RPLWuwNhsShZOHhjDwFfmqK2im+6LLziA=;
	h=From:To:Cc:Subject:Date;
	b=b0raHT5e+C/hHVD4oXKBOpkGGrqR/XLY9boBQK72+uIFQrZm7NJQFKRpbN7AT7Gu8
	 b7k+tOHjOd4YcGr/4lQVO9ze6lq2WtsXjNyNrvxs9+sXlnDKof3HJ4vZcjwzW3EJ5v
	 YQNs8fKNpSOh5buZKT6Gh8Zw+vL3NdbDz7LyM3EsakmGiy+hFX1uIdIaDXHAy5NTC1
	 qHslzbOJAEzvwwt4IdLXaQ5NxG6bQhmwsmIQmDC8HfB2gwt5JIQdPTModTPBvGeu21
	 MI4fnqHo1xzxoZ88w2o7EgrBLg8ATRSEy0JOp8N7CUom5mAFCxWLQK2lmMtl1k0uII
	 y9qHfXOPU8Utw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Adriana Kobylak <anoo@us.ibm.com>, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] bootconfig: Fixes for v7.4-rc7
Date: Mon, 14 Dec 2026 00:54:26 +0900
Message-ID: <undine-1797177266299032021-43148fccc298611e@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Bootconfig fixes for v7.4-rc7:

- tools/bootconfig: Fix bootconfig tool list, operand, and install rules
  * Check for child value nodes in bootconfig -l so arrays starting with
    an empty string preserve subsequent entries instead of dropping them.
  * Reject surplus positional operands in the bootconfig tool rather than
    silently ignoring extra paths and exiting zero.
  * Create $(DESTDIR)$(bindir) with install -d before installing the
    bootconfig binary so install never creates a file named after bindir.

- Documentation: bootconfig: Document the current config limits
  Update the admin guide to reflect the current 8192-node budget and the
  32767-byte initrd attachment limit (including NUL, excluding padding).

Please pull the latest bootconfig-fixes-v7.4-rc7 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
bootconfig-fixes-v7.4-rc7

Tag SHA1: 451e36b0483e85c0a2150835d40aa314a7c102c1
Head SHA1: 8a0224da5f808694b1fd0d00e26f0c8dcad179b5


Adriana Kobylak (1):
      tools/bootconfig: Makefile: Create destination directory

Eduardo Mucelli Rezende Oliveira (3):
      tools/bootconfig: Preserve arrays starting with an empty value
      tools/bootconfig: Reject extra positional operands
      Documentation: bootconfig: Document the current config limits

----
 Documentation/admin-guide/bootconfig.rst | 19 +++++++------------
 tools/bootconfig/Makefile                |  1 +
 tools/bootconfig/main.c                  |  7 ++++++-
 tools/bootconfig/test-bootconfig.sh      | 32 +++++++++++++++++++++++++++++++-
 4 files changed, 45 insertions(+), 14 deletions(-)
---------------------------
diff --git a/Documentation/admin-guide/bootconfig.rst b/Documentation/admin-guide/bootconfig.rst
index 3d6412458c8b..30bf89cf0f67 100644
--- a/Documentation/admin-guide/bootconfig.rst
+++ b/Documentation/admin-guide/bootconfig.rst
@@ -354,18 +354,13 @@ The final kernel cmdline will be the following::
 Config File Limitation
 ======================
 
-Currently the maximum config size is 32KB and the total key-words (not
-key-value entries) must be under 1024 nodes.
-Note: this is not the number of entries but nodes, an entry must consume
-more than 2 nodes (a key-word and a value). So theoretically, it will be
-up to 512 key-value pairs. If keys contains 3 words in average, it can
-contain 256 key-value pairs. In most cases, the number of config items
-will be under 100 entries and smaller than 8KB, so it would be enough.
-If the node number exceeds 1024, parser returns an error even if the file
-size is smaller than 32KB. (Note that this maximum size is not including
-the padding null characters.)
-Anyway, since bootconfig command verifies it when appending a boot config
-to initrd image, user can notice it before boot.
+A bootconfig can contain up to 8192 nodes. Each component of a key and
+each value, including each element of an array, consumes one node. Keys
+with a common prefix share the nodes for that prefix.
+
+The data is limited to 32767 bytes, independently of the node count.
+For a bootconfig attached to an initrd, the limit includes the
+terminating NUL byte. Alignment padding is excluded.
 
 
 Bootconfig APIs
diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 3cb8066d5141..c147ec6bbcb5 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index c85e58fcb6b0..62d245c5c6f1 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -170,7 +170,7 @@ static void xbc_show_list(void)
 			break;
 		}
 		printf("%s = ", key);
-		if (!val || val[0] == '\0') {
+		if (!val || !xbc_node_get_child(leaf)) {
 			printf("\"\"\n");
 			continue;
 		}
@@ -592,6 +592,11 @@ int main(int argc, char **argv)
 		return usage();
 	}
 
+	if (argc - optind > 1) {
+		pr_err("Error: Specify only one input path.\n");
+		return usage();
+	}
+
 	path = argv[optind];
 
 	if (apply)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index a93a40d11d27..7e131b567998 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -14,10 +14,11 @@ ALIGN=4
 INITRD=`mktemp ${TESTDIR}/initrd-XXXX`
 TEMPCONF=`mktemp ${TESTDIR}/temp-XXXX.bconf`
 OUTFILE=`mktemp ${TESTDIR}/tempout-XXXX`
+EXPECTED=`mktemp ${TESTDIR}/expected-XXXX`
 NG=0
 
 cleanup() {
-  rm -f $INITRD $TEMPCONF $OUTFILE
+  rm -f $INITRD $TEMPCONF $OUTFILE $EXPECTED
   exit $NG
 }
 
@@ -71,6 +72,11 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 echo "File size check"
 xpass test $new_size -eq $(wc -c < $INITRD)
 
+echo "Reject an extra positional path"
+xfail $BOOTCONF -l $INITRD $OUTFILE
+xfail $BOOTCONF -a $TEMPCONF $INITRD $OUTFILE
+xfail $BOOTCONF -d $INITRD $OUTFILE
+
 echo "Delete command check"
 xpass $BOOTCONF -d $INITRD
 
@@ -169,6 +175,30 @@ $BOOTCONF $INITRD > $TEMPCONF
 cat $TEMPCONF
 xpass grep \'\"string\"\' $TEMPCONF
 
+echo "List output preserves arrays starting with an empty value"
+cat > $TEMPCONF << EOF
+flag
+empty = ""
+array = "", "value", ""
+append = ""
+append += "value"
+nested.array = "", "value"
+EOF
+$BOOTCONF -l $TEMPCONF > $OUTFILE
+cat > $EXPECTED << EOF
+flag = ""
+empty = ""
+array = "", "value", ""
+append = "", "value"
+nested.array = "", "value"
+EOF
+xpass diff -u $EXPECTED $OUTFILE
+
+echo "List output preserves empty array values in an initrd"
+xpass $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -l $INITRD > $OUTFILE
+xpass diff -u $EXPECTED $OUTFILE
+
 echo "Repeat same-key tree"
 cat > $TEMPCONF << EOF
 foo

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

