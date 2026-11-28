Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888388;
	b=1/uZ7z2t+gopn499Vyhj4/JUZAM0Jc7CTzdYOdb1jnz/0X0eelp/yX5/HHV4tTZHVuHS
	 JFrR2ohtxzgsfm5PkOR5aQ5p0EKXW1GwOKByzZaFelGuU9yIJ7bMII7KxPc7Cdqs5SJdx
	 VLNHEnabPnpFRzVJIn31gM7ZMgEmpfB0WFkLSEFQKZy8+0NYB7L16tDTVyxMDODOGowAL
	 xuxseQcdd4bUSPEofXmMkAzPnQ7Ncol9J6Yi7TpL2UfDYH8ZhSKW9HlIgbXfgm8cE9p/X
	 4YI/I3hKlxbxjsZQXbxxB1PWQEmFffAdts9c/krY2387nweGn2/d9rPKXrpIuJEUJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
	b=xtOvjBi/ElSGchn4cetwU39Zv2DxTjcDnnot2n3N4JlU/mXuGJvR+v2YSTPooKLPU8Mj
	 io7ZzPRuRrSUu34cUMoSa92t/em7yG2yP4JFMlQO+I2dLlSO0180LzBQnw70NuYu4gPm6
	 +2xKMyC6RQhBACQBmOj07aUfrW2TzeprKciNpm5Gr+yOAiHEvzwQCaT1rCIq8KMKjgnLH
	 VysQFlZ50BQZtBKvecUSAqexXdAlNyBRsg9RJP+5N9wHuHPvA+clKlDiuKPwN471Zs7HI
	 xqSf5N5VjcR4PtVXofp8MtWap4eILL1WB18zzvlIE9ICEItYzoe+yMhQcKKnsIGX6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJP7LG1B;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3646D606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3646D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJP7LG1B
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so5829988b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 09:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888388; x=1796493188; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
        b=BJP7LG1B1vTPfPU2xFOFZbjor2mdE7woVso8fnUAgAfb4xccNmyGsfZh9YeU7DKziw
         CYjdxkAiDmsd59ZZOcFFv7Cwgq2iBEL1/aWM9c8qMkbnYwfL7lklSh2YSPR92lXTikFz
         WF+ix8sWMDX0fZLkAw+8SM2gNYxsId6xtxB7+7KjjKrBPWp1REYlNrvnMg4URZIq0gYW
         JxGaT12CO8BdlU0rN9PlFfIyKxXktXytABsGiPki3R4n2H/ZhfHqM7G6iknhrNIVNaLK
         9vKYQvpPUOW7RTyrvn8/w38qeePcepSRCGIL128zpMNJVpWCv6AavmxUJWg23U2x8bu/
         g3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888388; x=1796493188;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
        b=loAqm/mFwkxSJ01mnF3ILUyl8jtliztewS7K6gFuSR8U42aWAXtpZxBAWsjAwqbgoD
         lW6XuyrW9lL2QdKctuSy/oLYw2aZ2Ma21IXwj0VhUPsHQ77GmxC2v43GZ0TsfigMwMJ4
         Z8p3Bk8QI7p71Md0t5M7qKzu4Vy5MUpxvC4g0ZFSeL1mpRreAPDE7LsWF9lJ8w2+ll2v
         zRCYJVpmLTmtIF4zis9Pgo6Kz4lTtSGX/ZNkADrH3LY6b1I1W7t/rIw4pu7Mzpplg7pO
         z+6/mxN9QZT4bXqRDMCPk8ZIAteO2ZEiStpM7hU2y/F6Iduk+8O97Nw0e4NcRB6tO0KR
         QQBQ==
X-Forwarded-Encrypted: i=1; AL+hErGcpsvP6iz/tvv4ycVvBbcgzCgnL1kMNQ7SyqGNULThMAuwWfQ9m0pI0bDwOP+82FoTGwQ+SWyi7ZcNCYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y8uFxiH+hULJF6g6G4Wxlv4yHoKCC6XvdhnH7g1EJmhzqA6F7
	Eglb/FDyZKCM7WPjJP7zNE9Tb00oYvhT7m5n2fcCN9Psw3aTrXv4qc+Z
X-Gm-Gg: AZFdTZdi/KN5RlZjyjkkqRXmcpEZJIQnIxQ4Xs+oI1Dtb8/h5nE3IA4k5g8+SKVLDUH
	CPLwTLnI8N6QB6yjJYCijKdWPZrBN9K76vnmTdQgdoe+ld0RHTIWq9ewgXBAEEwIm1M0iVCQfhd
	Aphq6AtxJBe2fdeNb2z+H6Fjk+OL9Zmk3T7igdWOB3c3XvR/0+yQrbNPcw6kXStjiiMpV44pxSl
	z1UQkp84m6d8RJVig7cfAK1JHtSYRhQvh3kiJ6atjugdG91IU/Rjda1ofDlVA1JeEl4fsk5Il8F
	1wp3JH9NsR49s3tlTFOEtPiKvG02bugH/gicuZXLm1XSnrbfx64fxMeDzJhCwGttVyg0p3V5WXu
	IJ7MHkhN4XdsGFDkS/xsw/wivdZAte10rTI9C15wE8F2U97MSGEvTVsbAigTs79IJ3pobEiIbv+
	a2e4tZRDbmAHvtEchV7evapyzGkFGsnI0SeLReM7WPhxdddcv0zVM68pvoCHSDx6yzeSTbJb/wc
	EN7nB8km1D6s5r+fJdBwg+lUHL79rqjwDCvUS2+6M+Ta3ulWrWVS4dj/TT0szmCyhvgoUZYvf+f
	gRKJYzdG1YH+fysGO3++2ba3Z0P3ZBnHPvAu1iLKMSQ+Qyi7YObrEhLLI3I9zXnTxIhGkAc/O1C
	675lmL3unz05IQGfgV5tvryGrAEpugGKaIrE=
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr25148090b3a.1.1795888387284;
        Sat, 28 Nov 2026 09:53:07 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm14713220b3a.17.2026.11.28.09.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 09:53:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 17:53:06 +0000
Message-Id: <DN71AV8VDTH6.1S8NU2DSICAU0@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 1/2] selftests/bpf: Move FUNC_REG_ARG_CNT to
 bpf_arch_regs.h
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261128091007.25084-2-yangtiezhu@loongson.cn>
References: <20261128091007.25084-1-yangtiezhu@loongson.cn> <20261128091007.25084-2-yangtiezhu@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Nov 28, 2026 at 01:10 AM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> prog_tests/uprobe_autoattach.c and progs/test_uprobe_autoattach.c
> to fix silent assertion skips.

riscv still skips arg6, arg7 and arg8.

> +#elif defined(__TARGET_ARCH_riscv) || defined(__riscv__)
> +#define FUNC_REG_ARG_CNT 8
> +#else
> +/* default to 5 for others */
> +#define FUNC_REG_ARG_CNT 5
> +#endif

User space doesn't need this macro.
The skeleton takes the size of a[] from BTF.
No need for a new header and a Makefile.skel rule.

The diff replaces both patches. 

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
index d5b3377..5d9e016 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
@@ -17,7 +17,7 @@ void test_uprobe_autoattach(void)
 {
 	const char *devnull_str = "/dev/null";
 	struct test_uprobe_autoattach *skel;
-	int trigger_ret;
+	int trigger_ret, i;
 	FILE *devnull;
 
 	skel = test_uprobe_autoattach__open_and_load();
@@ -49,24 +49,8 @@ void test_uprobe_autoattach(void)
 		  "check_uretprobe_byname2_rc");
 	ASSERT_EQ(skel->bss->uretprobe_byname2_ran, 4, "check_uretprobe_byname2_ran");
 
-	ASSERT_EQ(skel->bss->a[0], 1, "arg1");
-	ASSERT_EQ(skel->bss->a[1], 2, "arg2");
-	ASSERT_EQ(skel->bss->a[2], 3, "arg3");
-#if FUNC_REG_ARG_CNT > 3
-	ASSERT_EQ(skel->bss->a[3], 4, "arg4");
-#endif
-#if FUNC_REG_ARG_CNT > 4
-	ASSERT_EQ(skel->bss->a[4], 5, "arg5");
-#endif
-#if FUNC_REG_ARG_CNT > 5
-	ASSERT_EQ(skel->bss->a[5], 6, "arg6");
-#endif
-#if FUNC_REG_ARG_CNT > 6
-	ASSERT_EQ(skel->bss->a[6], 7, "arg7");
-#endif
-#if FUNC_REG_ARG_CNT > 7
-	ASSERT_EQ(skel->bss->a[7], 8, "arg8");
-#endif
+	for (i = 0; i < ARRAY_SIZE(skel->bss->a); i++)
+		ASSERT_EQ(skel->bss->a[i], i + 1, "arg");
 
 	fclose(devnull);
 cleanup:
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index 6b930cb..8a30827 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -270,6 +270,8 @@
 #define FUNC_REG_ARG_CNT 6
 #elif defined(__TARGET_ARCH_riscv) || defined(__riscv__)
 #define FUNC_REG_ARG_CNT 8
+#elif defined(__TARGET_ARCH_loongarch)
+#define FUNC_REG_ARG_CNT 8
 #else
 /* default to 5 for others */
 #define FUNC_REG_ARG_CNT 5
diff --git a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
index da4bf89..e59a4b8 100644
--- a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
@@ -20,7 +20,7 @@ int uretprobe_byname2_ran = 0;
 
 int test_pid;
 
-int a[8];
+int a[FUNC_REG_ARG_CNT];
 
 /* This program cannot auto-attach, but that should not stop other
  * programs from attaching.

pw-bot: cr
