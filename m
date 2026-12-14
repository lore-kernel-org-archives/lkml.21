Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269476;
	b=teOuvG1G1nnPKDBlDM6pW113Rug9iTDl7JgVxGkWvtkzCgdTkAQEb90UnsXGITD5Tgf1
	 6DrGINQdCfRzCB9FlD57NS3x18nJC+xM0clr3/0IO0JEdYGTmFeVjO/72k03aLiyiF2kz
	 FKFWDBapE2rOL+NK1hlx2Ptuvxuxj84CFcCduGBBOWuBmaY7ZIbhR7ADtxe7tRz7UZoPV
	 /ciFlGQ9IKLVNEAnl9RLpg5Az8+hSXXK4axQp83WlmmAdVkbQBpmt5tEO9N/iVdA7gfIm
	 9/NDB7/0RujgReuPtF+4La70nFSmgd9q77U7xzrZxzfuRSbVLXwqFDlf04/YZiwEXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
	b=wsLgGgCbRMEBmcHl/+vT1CiO3Lfft1m/0I/D+i+s3eDMQmWp2BG8p/ZBpMVFKS8nsrvE
	 WkrhMAme8EUtD4xOuDKTx68jZJt638fvjr7h30OmQUb1nY7Liq+TV3XMQOIf1NIJwf/0r
	 cvhSi3CBr67f5SY7paSGHk6JdaiLiO8jeJFYVH+0RGKXSzPWSPbb9+VugHV4V47/ncWcG
	 dktYy8MLh90oTFo5nGdecyGv99yGV4OOibxLjMJK7HrGj7Ur9VDSd21dvkxkUwDySHQYR
	 Yolk59aMRfGPsBttojKTpvZWI8gaKyTDrlqwVyI57LDzhrSwINvuEVtGHB+qhAPqjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJxS4Ghq;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3182A606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3182A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJxS4Ghq
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso245845a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269475; x=1797874275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
        b=aJxS4GhqWBsEEZ4Y8T1l5lWo6wdD60eo9CCfbcnkGSjXMFZ1LxbW8PXcUuqdrff1WF
         IveoMnUJKD7nPyUFd9ItHripZALaNaSZz3uFr6H/OVdh29QWu+HxTL2WDoWOfqHvTAHB
         udJYNsXOQcfaXak+Z7bTe5ChPqoQTsijStx3KTQmjGfetHu9+o0Es+oOtNk7e4QtY/lD
         QI/lziFOU5lHzhAANIHJvkEC2OtgobHp0B+eIDsZn11o5pTMPDTwDBVnmUCPOnfn5Ifo
         TIqLMbFJk+Vk4rieff4zjIgARPq98cfrqH0IrS803mlyfuENzQMFEziVGAR5qvFBqrpW
         DMCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269475; x=1797874275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
        b=d7PXHbQSDZkQznGjkhbugd5f/88FEbsHagHIo5S9vz7C3i35ShI8hszYW7JkZSze7u
         nt9R3aFnoZwhFhCCVxTbv6l9qDKZb9b6D0eIoEkV/WF/iVYps2RgONP/ZlFwmazN3Jok
         ozM3dA8E83Rwfk74iKZOc8EmusEVu7/zdfMDTLQeDMEh6H/V26rbIxL6wZrnlG54raiH
         HSlbafH4ktDuhw/57Vnx9GXRSA4wuexL53+8kdfXXez2oBymBXesvM7+oQYcRFblu0ww
         kwoc2YMI4rcFlc0V8TkI83Cb45wuglPjBBb0klopXlhRgGoRFRk55+sf/J3gzRjPx1Kr
         lT1A==
X-Forwarded-Encrypted: i=1; AL+hErE8g/shj232Fb71wd6q7mwc8NTh+SgdaASFpRUwHzwotcc7ma/m/LGBmg9MhjbukzO2UqQ5aYQ8GDI3mpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu4Sk/F0fSAxGOsU3veThTDTJf1lZOFHOVG/ph8qqFIPMYXnF2
	0T4shRnbBtcPlNlsrczF2aD+QruAFKcBcXI8zn3ab+6pPsfdgLWExMW1
X-Gm-Gg: AZFdTZfcj+jlSSzvh0ko1ukctjc6lfCYgP7dp8PqnnRBBQMNMbm1mvk057Qc+3H+nn+
	e27YyTeqV/KbFMLgOT+bpqnVxrcWRYtaiy3szRIm9BG528lk73AIkwbrOsGI5trnx4qHwzwB01E
	8iqUwHS+0GtqYuVvgHdq63u8Kxrs1ntyTU8h6sTFig3PxZGz3FTX7i4pJjWA0m2N/ZZdoRb4CGT
	HnrcYpBJr1jHbAGztzigRwu7rnOzmpKqbJ2SuLfDSc3mkdctl4Z7nrPI+/nRbItoW1LmJKBTkar
	4m7ZdO6eqMcFbqNAIJjEvuy/PyQNIE74/6hxk2eaY6Qjg4TJe2zB9oA0l0/I/pZrDaEplRQ9OuI
	/dpOzIm+mwOqXvSX7yWpoGVffUIadORfr84hMZon3dPTl5O9sGr9uYYGcYZ8Ttq1vuVb+8I9jcO
	FJIMZy5HJtl0yZQPNdubzlmFexa7IPCR3CAvadiP2sx5h69WZj+GqBZX6MGNqM59fl/rf73M78t
	bHnU1GFgUPmi/+GN953HZ0xfgPvp4IScq7pHvnh0ZenFNDtKgLpacXdGeL9ZlVOYGGCR0pMOY5w
	AR9HQZzDBKKPqslUCUPbEL5ioNxnCOGJfA2ApTLPIHSlvlg05SBBKKhQ8P/IsuEKzGp3ZUDfBVI
	/J365Vn7ORNs=
X-Received: by 2002:a17:90a:dfcd:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b8ea01143emr5317158a91.48.1797269475381;
        Mon, 14 Dec 2026 09:31:15 -0800 (PST)
Received: from mac (ec2-13-115-89-227.ap-northeast-1.compute.amazonaws.com. [13.115.89.227])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5e527fsm937872a91.5.2026.12.14.09.31.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 09:31:14 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/bootconfig: Return parse errors for standalone configs
Date: Tue, 15 Dec 2026 01:31:05 +0800
Message-ID: <20261214173105.84738-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a standalone bootconfig file fails to parse, show_xbc() reports the
error but returns the file size. If the size is a multiple of 256, the
shell sees a zero exit status. In particular, Kbuild can accept the empty
output from bootconfig -C as the generated embedded kernel command line.

Return the parser's error instead of the file size. Keep returning
success for an empty file, which can also be an initrd with no bootconfig.

Add coverage for all three display modes with a 256-byte config missing
a closing brace. The new cases fail before the change and all 115 checks
pass afterwards on arm64 Linux. Also exercised Kbuild's
lib/embedded_cmdline.bin target. With the same invalid config, make now
fails and removes the output file. A valid config produces the expected
command line.

AI assistance: OpenAI Codex identified the error path, prepared the
change and changelog, and wrote and ran the regression tests.

Fixes: d052e1c6909f ("tools/bootconfig: Show bootconfig compact tree from bootconfig file")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/bootconfig/main.c             | 5 ++++-
 tools/bootconfig/test-bootconfig.sh | 7 +++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 62d245c..5d173f5 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -372,7 +372,10 @@ static int show_xbc(const char *path, bool list, bool render_cmdline)
 			pr_err("Failed to load a boot config: %d\n", ret);
 			goto out;
 		}
-		if (init_xbc_with_error(buf, ret) < 0)
+		if (!ret)
+			goto out;
+		ret = init_xbc_with_error(buf, ret);
+		if (ret < 0)
 			goto out;
 	}
 	if (render_cmdline)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 7e131b5..0411ba4 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -279,6 +279,13 @@ xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
 $BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
 xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
 
+echo "Display commands must fail on invalid bootconfig files"
+# A 256-byte file size would be truncated to a zero exit status.
+printf '%-256s' 'kernel { loglevel = 4;' > "$TEMPCONF"
+xfail "$BOOTCONF" "$TEMPCONF"
+xfail "$BOOTCONF" -l "$TEMPCONF"
+xfail "$BOOTCONF" -C "$TEMPCONF"
+
 echo "Mixed value and subkey depth/length limits"
 cat > $TEMPCONF << EOF
 k1 = v1

base-commit: 8a0224da5f808694b1fd0d00e26f0c8dcad179b5
-- 
2.50.1 (Apple Git-155)

