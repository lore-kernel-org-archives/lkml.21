Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710868;
	b=4ArmtcfnRTUaGJV4gHDWaV57YQPfadrDOBSVZIgC0mWcv4Oz25Iwij9/dw/bwT+3/G4A
	 XuMTBdtlZe9UT4YXd+y/eib8uuzQVOO7YdtLuEWBQ7mdZeZO3Rp04lt9wpQ7Z/6pn1LKc
	 yr6JcdB6VV9VCRou9vfihHIT29UiNfwusyGdmTTwk6vfjhXLIJFCkhpbpYRAlLcPENbVg
	 dBaNHZ+0QDC1b060CXHmrT+ewacMeZ3CkQkHeFp0JiA+xg6JcTD8Bs9IiJDkHBhIfg0j1
	 7QaC7Xuj3H4Zqe2fRRiSqbPc5DA3rxihHbbJWEjdGHdA2e52WwnuH3/RF51HHZ3WcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
	b=n7tWdDb+3iOH5tMegbvcQKYNvJ54vBC/NE5MNTCaHUwGX5XVDL69/4CgDjDOcCquUPry
	 iZDkjL1N6IiBr6kck9Y9ur/hfxtn5o2iofpqHla4BCzaMUFBXUzGx45X04HGnIWJd2+8j
	 YSvWE3AY9WwQ3caT8os2xfeiP0xmTAuFqq9LdxKqfchpScAKCiRc1E1ZAHrO4DM9BKskB
	 tskQTYX3sOZ+x0Ds4IV5QXmuQESbPndjLVeZ58w4iOPjtZDuSIjY8hOjlNs6XEktLN/XA
	 D1gPn6JR/YtLrAR9AmIJrlCDEoEfr8qaD5jhcr+qmy7D9TSY2lELI6VQz7uAhvVcJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLogLKj3;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743E1606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLogLKj3
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2579998a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710867; x=1797315667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
        b=SLogLKj3Kc3BKLw4YP+udkRt2NnXTsvRghF76Rv+0JuZmPgTnI1p/lX0HMMhibt1rw
         BN6H04VnyYvdlGm1TS1YOH/BfVgJ8Ylatj6IuAjuKRWt8JSZzQ7nGjmbOm1HaPfH8Vbt
         fLU+D6nQVOsbk/aiav5IqSu5F1AQOKwXM/ZyeyxuA/XVXmmf76iAlLM+Q2olLADxvfN2
         9c3pYrPYGnNGbnSPFUqElliCckDuzZE+1MYUsmWK+GDjkyfZsgtDaSVHhGtzWdgdn8z/
         HE9SSj9max9Byu5+AU/koJWysT0nDeTpZSd1c8aai38tBtxpSLzOij6iFhiq5Y70eWVc
         QW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710867; x=1797315667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
        b=VEngTPovDsBvX+2xGOu04jvDkZONylx7MZQx5jE8fITwJWOh63DJIQ4+F6sl1n4wwO
         i8LE1dQ4KeOasApYVtWZYvcJObKUIo8KbaGbYw7bMQNsVSx9kuLK2Xovvx5v3z5G7PlW
         +Zm7Ph0Sal8E+vGgCe14Y9jf5FoOOd2Ho8+qDMU5//Q5YRaTiHLxR2Jkr5jT46ip9Wp0
         Zga74IgEbYKq2q+l0ToxEpKIWsHaml3JV0P5CkGrA0EqeemiVyhO+rtZEoZBN1YOKgQo
         xUIIFMV8+vajEbq0/3hD4JM7Vfwf202Oz6tEmCGT9sFKVuFjmqPav5pHxYX7SMT8BAc+
         20NQ==
X-Forwarded-Encrypted: i=1; AL+hErFOlshfh2pWgw15dEUDj9y1ODIvnEV373taIHp6/Z+NxJtuqADJUzb3eybGt73DsmsyFAG1hT6MkhHGwg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJlS0zBfzXYf8CF2qNaP5VICZdekJUGEkTcGyxInfPB33IeO10
	C4yz1j5gSxvWanY3YQoNX/QfCR+rUiC9u03tzzpgrxCzfIQL5Kn6eLuh
X-Gm-Gg: AZFdTZc3mhLkPgAPLb54rZpyIzG9FUVMfx/71H2YTSVpyeifPTFSmMWTlosOe/CwtkJ
	gUDInFXW9uCaYVqgDnLikyHRbN4qWZoDJlbACELqztmhTjX/yGYj+PAvwloGB72nSfA0jmL5g+l
	xEd9uiJjXpog6SSKfEzazQM0Tr0r8Bn95B8Akoo61rVVz9W44A+imbbcBnquFf58buD6BaoONUC
	AwbGEzAvln+b9+vbbrJge8YYNOQ6sLdkZyJBdwHVhllf9eGaM2ok+LTOld/ahW7VGmrGBT2RwVY
	NxuVs/wmmprC3i1DbIsbFzEF3lv+2EZf19Ipla7TELzYppk2CMDE5W4OVr9Xg2pNMl5TMGUno0Q
	ld1brdIH+dFFIlY9LUTk8NuECEcbthlLmCQP829lqYs4TH/VuH50oCTQ8GOYItlIlaZSZGGM5gI
	Yp3p6TzzbGte4mJRHFJciS0/TIRqFO/ahwC6iscG9saY0cUiZ0xNj5tUZQkK0vmCzuQ5Bvl7Psq
	I68dchOs/N3Xe7spwede/48ja/q6hQ3KCiEZh4Fs+8t0oHLeaq7tjB9X4+wOdJfngbcD8Jy13lz
	5eGqv7RefcpdJ6T9wxTuwHcZtVEGO+X9Qz+8Ia6FPEtKkac6/zhplxu+eVpugj40LwfneQ==
X-Received: by 2002:a17:90b:264b:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b5e0549873mr11710018a91.5.1796710866691;
        Mon, 07 Dec 2026 22:21:06 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm983225a91.0.2026.12.07.22.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:21:06 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Cc: joannelkoong@gmail.com,
	miklos@szeredi.hu,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jlayton@kernel.org
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Tue,  8 Dec 2026 14:20:27 +0800
Message-ID: <20261208062027.3156547-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201101031.2981145-1-kurath0307@icloud.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com>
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

On Tue, Dec 01, 2026 at 06:10:31PM +0800, Yuxiang (Kurath) Ji wrote:
> When the write-out fails and the mapping recorded a write-back error,
> leave the error on the mapping and go on with the change, so that
> fsync() and close() report it, as they did before that commit.

I tested this on v7.4-rc6 in QEMU, TCG only (no KVM, no real
hardware): x86_64 (q35) and 32-bit ARM (ast2600-evb, Cortex-A7).
Servers: fuse-overlayfs 1.13 (Ubuntu's 1.13-1 package, libfuse 3.14;
x86_64 only) and a small libfuse-free test server (both arches),
write-back cache, backing tmpfs full.

GNU mv 9.12 of 16 KiB, 64 KiB, 1 MiB and 4 MiB files onto the mount,
moves that exited 0 and removed the source without storing the data:

  x86_64  v7.4-rc6 53/86, with the patch 0/86
  ARM32   v7.4-rc6 42/43, with the patch 0/43

On x86_64 every 16 and 64 KiB move was lost (40/40), 1 and 4 MiB
only some (13/46).

futimens()/fchmod()/fchown() between a 1 MiB write() and close(),
runs where the call got ENOSPC and close() returned 0:

  x86_64  v7.4-rc6 20/26, 22/26, 20/26; with the patch 0/26 each
  ARM32   v7.4-rc6 13/13 each;           with the patch 0/13 each

With the patch (applied cleanly to the v7.4-rc6 release) every mv
exited 1 with "failed to close" and kept its source, and every
close() after the attribute call returned ENOSPC. I did not check
that the new times or mode reached the server, and ran no xfstests.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

One observation the patch does not claim to cover: after the same
1 MiB write, at least two other calls still take the error from close()
(x86_64, both servers, 20 of 20 runs each on v6.16, v7.4-rc6 and
v7.4-rc6 with the patch):

- fallocate(PUNCH_HOLE) on the writer's descriptor returns ENOSPC and
  close() returns 0. The program is told, just by another call.
- copy_file_range() from the file through a second, read-only
  descriptor returns ENOSPC and the writer's close() returns 0. The
  writer's own calls report nothing; I did not try fsync() there.

On v6.15 with fuse-overlayfs, close() still returned ENOSPC in both
cases (10/10 each). By my reading both calls reach
filemap_write_and_wait_range() via fuse_writeback_range(), which
clears AS_ENOSPC as write_inode_now() does in setattr.

Miklos, Joanne, a question, reasoning only and untested: should
fuse_flush() also consult errseq, not only the AS_* flags? The report
tried checking the file's errseq cursor there without advancing it,
and found that the attribute call and close() then both report. With
this patch setattr no longer takes the error, so that double report
would be left only on paths like the two above, where close() now
reports nothing. (On v6.15 here the attribute call and close() both
returned ENOSPC in 36 of 78 runs.) One cost I can see: a check that
does not advance reports again at every later close until fsync()
advances the cursor. nfs_file_flush() has a similar check,
filemap_sample_wb_err() before the write-out and
filemap_check_wb_err() after; since errseq_sample() returns 0 while
an error is unseen, that form also reports an error recorded before
the flush.

One outlier: v6.15 also lost the source once in 86 moves (4 MiB,
fuse-overlayfs; mv warned only about preserving times and exited 0).
I have not looked into it, and did not run v6.15 with the patch.

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
