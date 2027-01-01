Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763359;
	b=rI5RbvONr8s7kMN9gz3tdB9H83xB2gIhgTI0UNAtVh8yr2UKL0D3MZBxvt5blujRvOhR
	 EQIyU0LR/HTNL9HaSL9VCfaId7KbKHJBWFyAvEXUOi8PlrG5th+3yf5YSU6Fs+hPxv/HQ
	 ieiS8QQG1swBXecpjWnXvrZPy+SKU/+H37FQ95WDT/teOgwcTU1nxA6AZ6d5duRJxtrkD
	 BB2ZXxSqwGqRus61A9N6aFf5Em36elKat1avbut5ixfYlSsQmdnO4RTg4zA8kUseAfOai
	 qWoAeYQe57rEHAx/40LpkdiJaJ0EDUwgHiS5pSLjtI/1j/Xkqr1ipdvngeZB7uHr/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HX0J7sJx/pAM9Y1nLbps+NkwhC435AGXKjXs0sNDMjc=;
	b=aY8M59tl2a4QXLakq8yja0VMWtXgNxzRTUfBupyJfbyf6DKjn4wZBurd+oVwBNnsfUxG
	 qcpbG9FJQmsarVVE+0UuhfsS/G1J35MwOEGu0xYjZ0WcWHmnQVSE9G/fCSGu4PrJSQ68O
	 qYBXanuw4bNgPNlA9JAZUwiAA8uRAWw1vWIg/uZsSpiSa2CVUJ2WLnWnet16e1TbhAa9P
	 +OVyvMpucMQ6y5S79qt+ZaHC19mWrLZpKTJSx1A94CIqPyLsWSJVJVXEAJR4oJbc2SkOp
	 AtXi2HF0Cz0SZbCP7Na8E71jMyVNk708kDgFtZk7xrGR1+j0JgBmu8x+A0Afu3o/GVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQG9ueap;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50667606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50667606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQG9ueap
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so306475e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763358; x=1799368158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HX0J7sJx/pAM9Y1nLbps+NkwhC435AGXKjXs0sNDMjc=;
        b=ZQG9ueapo2HrW/WHtuXyLxtvB1R8hZ5z33+ajzrR9lNb4wVbMKcdg7bDuY+gH6V0iL
         tNTJISrSPbk5miMLdCHMyzKBlix+6HJLSX0Vumu8jYJUpVCC/UeqY2UzBzdRDTru3VR8
         aKFW2yIrDwEyDm/WHaYbaMwHBtoZ6ytU+Rvfi0Mxtsr+5xKlICMll+r5+qKyq8eXTsFj
         fky4mPh0yPZ276XVayJ9kFzIJ0OXc6PvCbIMl9xoTFPyfRo/BIHVFNh71yjvOIBTsSN2
         dcYWcb3n0S04LnuPUv9xfCo3n2kxul2lgjfgEA4Xp4PfrpnVSqK8Lf+mqMJSlMRSloNF
         LYGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763358; x=1799368158;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HX0J7sJx/pAM9Y1nLbps+NkwhC435AGXKjXs0sNDMjc=;
        b=r0AyeOCjC6196tNSNmHH0IimS32sfF2GzVKV56anfS+aY+/P4Co3oYdOKZLTa8TpY4
         lnr7CSM82vOE48vgXKe/Je140XKH6avvtylkWrNspVzBjPs7k4l7Rrn6sT6F4kZ83KfX
         ujDlTu2jS8yHM93Ix3Vw7MFBM/XHazncYMpwQNGjd9rggiDKCnSN6EnrYa8kBUdsZajP
         0OkkP6Wku+xyHLZkP7hxxX4UUmwsLAb7x+Q8omxyCSEBJ/z4h2huFPQCL0HKfrGtOm33
         Ms6kPit6xUHk6cSQeZ1fXLv522Vkx/vRhyF2D+W2opLA543TxGSWb1DmO8+0/5XiIcIF
         kIyw==
X-Forwarded-Encrypted: i=1; AL+hErGCz/2jbUuSaW7DcbtCJI5e6hIdKvinq8VcvlYUtHz3aTcpWJxRVaZthbA9RO/kTjAujzyqMhsfOT3ritA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7h6X9/e2KEsXqT+xrta9OBW4gp9iQAkjpHhxaYPyk1JSfFzgV
	xO15X/Uq1Ftos/RdLRWhUdMSaMI6sEN7UvewinKJGLdHYoEJEyJDUHW5PCFurcRR
X-Gm-Gg: AZFdTZfuUzvWtJNBCGWM84z/m8GKU++alrku5PR2AltNdIqoioKLV1SgG24o/1Q+1vX
	FWNb79mFkcAQk3nDrHafh46N6pYXSsck8VvolYejUYWS+8r0YoeZ+bTrsBX2jypF+hgK+hWQXu7
	ZOh5k7CLF+AHpKc35JufhZimOZmae905SMr/RibltELy1Lhi3LnOYbJ5EzDVgMFEDLmxPFV3t3F
	nFApmKpLjz/czThQnBKKhglFuyZpsg3jrR4vqwc0GhkfABdtXb5VrBKrkwLsuhIUsEwHqcFs6Ee
	2r+3A4mUkGK650PNFTxVBASIrO36sLwnQ99phUB9SJM0zvJEyMpnM0Gc20pRzvuRoG1442PsMmz
	c4x74wc/2Co/b4lohRZFDMEhQFAtLgSgpnQ2B9bRZSTs/vcT2XwxRxScjuSssXH96upIe6RnLJg
	DHSITRyBJffV6JR8gZsXcHpCDxUZL799f4To7JMbgsey/+OtK+51hNzkmfBgJrXNohYBieNz9LA
	OmYFdDkTQUaImmx9dYBRE2u1KUFxCdzisTRMoN/tYFSQYOSrMlSQxss87o2FukAjhKcrS4SA1iR
	1o26stZqaj+DespJdWGCcnRJpXYAR2YA9VXtd7CYxj3jb/QbA/NwxgQtOmmSDIYrsd5BeEAe4BQ
	=
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr476895025e9.13.1798763357619;
        Thu, 31 Dec 2026 16:29:17 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1200636115e9.2.2026.12.31.16.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:29:17 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>
Cc: x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Andrei Vagin <avagin@google.com>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	linux-kernel@vger.kernel.org
Subject: x86/fpu: sigreturn can spin forever with a compacted APX xstate frame
Date: Fri,  1 Jan 2027 03:29:15 +0300
Message-ID: <20270101002915.350007-1-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

From reading the code and the SDM (not tested, I don't have APX
hardware): the sigreturn fault-in loop that d877550eaf2d ("x86/fpu: Stop
relying on userspace for info to fault in xsave buffer") closed seems to
be reachable again on APX machines, because a compacted XSAVE header can
move APX further out than the size the kernel faults in.

Since fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
buffer"), check_xstate_in_sigframe() shrinks fx_sw->xstate_size to
xstate_calculate_size(xfeatures, false), the size of the standard
(non-compacted) layout, and restore_fpregs_from_user() does:

	if (!fault_in_readable(buf, xstate_size))
		goto retry;

But the XRSTOR there runs on the user buffer as given, and the user can
set XCOMP_BV[63] in the XSAVE header to ask for the compacted layout.
The kernel doesn't look at the header on the 64-bit path (XRSTOR does
its own checks, and a compacted header is valid), and the kernel never
writes compacted frames itself.

In the standard layout APX sits in the old MPX slot at offset 960. In
the compacted layout it comes after every lower component set in
XCOMP_BV, and XCOMP_BV may contain components that are not in the
restore mask. For every other user component the compacted offset is
never larger than the standard one, so the standard size covers it.
APX is the exception. For example:

  - fx_sw.xfeatures = FP | SSE | APX, xstate_size = 1088 (960 + 128),
    so the magic2 check and the fault-in cover only [buf, buf + 1092);
  - the header has XSTATE_BV = FP | SSE | APX and XCOMP_BV = BIT(63) |
    FP | SSE | AVX | OPMASK | ZMM_Hi256 | Hi16_ZMM | PKRU | APX, which
    puts APX at about 2440;
  - the page after buf + 1092 is not mapped.

Then fault_in_readable() succeeds every time, XRSTOR takes #PF every
time on the APX data, and the retry loop has no fatal_signal_pending()
check. The task spins in the kernel and can't be killed. It burns a CPU
but doesn't corrupt memory.

Going back to fpstate->user_size would not be a full fix either, as far
as I can tell. XCR0 is fpu_user_cfg.max_features, which includes
XTILE_DATA on AMX machines, and as I read the SDM XFD only faults for
components in the restore mask. So a task without AMX permission can
put XTILE_CFG and XTILE_DATA in XCOMP_BV and move APX to about 10.7 KB,
while its user_size is only the default size (under 3 KB). That variant
would need a CPU with both AMX and APX, and it would predate
fd14edd82077.

I didn't send a patch because I can't test it and I'm not sure which fix
you'd prefer. Some options:

  - when XCOMP_BV[63] is set, compute the fault-in size from the raw
    XCOMP_BV (not masked by user_xfeatures, because of the case above);
  - reject compacted sigframes, since the kernel never writes them;
  - make the loop killable with a fatal_signal_pending() check. This is
    probably worth having anyway: another thread can change the header
    between a size check and the XRSTOR.

Andrei's "Allow restoring signal frames with larger xstate_size" series
touches the same code, so it may be easiest to handle it there.

Thanks,
Orkun

Assisted-by: Claude:claude-opus-5-5
