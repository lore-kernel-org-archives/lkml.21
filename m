Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148551;
	b=05vkzWkOw8GSjn98E6ki5JVTbMCgDFRnqylGT7pCwQtG98flTCmi/MQbRh93GWo0L9uR
	 prBP9ZPLcgjCW/YKTmDPT7Bi3DQ04Jd6N1ju9pSI0arKVgJ0ryCZnQG5g51s1OK5sMXo/
	 3e+3Z6K+dPPI8L0hJ6AJWXaF6M/qFN6PDJtV3SpzgJWohRTRGT+MGSXMK60LcKCj4JH2Z
	 nlTZIl99hsMHvaLoQkm0c+4bfiwI4cy/M78JrX9VJBUrISpL3ciFoMnoJHiz6hL7hF0Kq
	 M2tGV34XOXScSCa/fh4YaceBgZ2RyzE7pC2H7ruI6XJL8xqLydp3O2eFtjy8FSvrRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148551;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0a38kuBrHrAvMZLmCu9xy7gOq1kjyIQdww/FMDZwxPs=;
	b=kNEGDRybDyqZ7G+5JlIuVImhCdeikEZRjsMA0CBryU3tJXDcmjGOAMGLd918etDAZSoM
	 LSmm/ril6toUvmI24kxHoYz8oghsh7CowmoM5JknKp8zoHz2oOxPdei4CVhG4LMneTYlX
	 70MBIUaLrF+9p7qcwnavqocUKvjihMWFhzDA44g/BprRCfbm7sc5kQeEk0naL2SzPlWj7
	 nfEh6WTFMs1uZY0rxc7ivexV6qlvjSv3F6EFtnxtwzirzXwv4WnB0X5oASjHEIDY9EtWr
	 igWji6YSzYtbHpFEzuWUGBG8OdTkj9Wc8uxakqSDhVpxfLB4iVvg1vqde929CBDG6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ClGWyM39;
	arc=none smtp.remote-ip=95.215.58.165
Received: from out-165.mta1.migadu.com (out-165.mta1.migadu.com [95.215.58.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EABC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EABC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ClGWyM39
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kzhVVmZNNWVXRhPCtnkLauLyeoQY0EoZDOZsDhc5TQk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798148548; v=1; x=1798753348;
 b=ClGWyM39z4HUvc0HnMYnz9xzwhA++fcF/ToPNNcM2wx8AklzBTcRIqJg/O7tGJrE+djUJXh8
 1D0upZ7sQf3K/E4fVFSuh0csSjIKxON7hoc+lfVov//fl7GQor+nzRBjDOf7HIw5AEZb6mY+gU8
 T/rTuXoUDRErow5AdlnSsFhQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c72bd90badfd6c27;
	Thu, 24 Dec 2026 21:42:28 +0000
X-Mizu-Trace-ID: c72bd90badfd6c27
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 21:42:24 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: sinha.aryan03@gmail.com
CC: akpm@linux-foundation.org, arnd@arndb.de, baoquan.he@linux.dev,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, pratyush@kernel.org,
 rppt@kernel.org, tatashin@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_kexec=3A_Return_-EFAULT_when_c?=
 =?US-ASCII?Q?ompat_kexec=5Fload=28=29_fails_to_copy_segments?=
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>
Message-ID: <5D64D2DA-6AF7-4F4B-B306-F96BDAD90057@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 24 December 2026 15:15:42 GMT, Aryan Sinha <sinha.aryan03@gmail.com>
wrote:
>copy_from_user() function returns the number of bytes it cannot copy.
> The compat syscall passes that value back to the userspace, so a bad
> segments
>pointer gives a positive return value and it looks like success.
>
>To fix this, we return -EFAULT like the code did before it was reworked,
>and like the
>native syscall does.
>
>Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")

Looks sane,

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
>---
> kernel/kexec.c | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/kernel/kexec.c b/kernel/kexec.c
>index 90756dc63..614af1ec9 100644
>--- a/kernel/kexec.c
>+++ b/kernel/kexec.c
>@@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, entry,
> 		return -ENOMEM;
> 
> 	for (i = 0; i < nr_segments; i++) {
>-		result = copy_from_user(&in, &segments[i], sizeof(in));
>-		if (result)
>+		if (copy_from_user(&in, &segments[i], sizeof(in))) {
>+			result = -EFAULT;
> 			goto fail;
>+		}
> 
> 		ksegments[i].buf   = compat_ptr(in.buf);
> 		ksegments[i].bufsz = in.bufsz;
>
>base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
>

--- Thanks!
