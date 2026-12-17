Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499755;
	b=wJOq3ShkCcAoa6sqZHorHwLfHZCNc0BZnFL5Tx1UgEMFumacuL06JgrlT/eoQ2+2m1I1
	 mUxAPtUYoJyVEc9G4MgnUWO8NHVkbWDn3NNfRgUf6kZmphFCUqP2/BoT+6RKYVgs4JTaW
	 UBL2bXD/4K0spOPmb7RJZ3OuLH8wew3bIQEg7jCjP/+droNl90pSTRCOA/5ZYKrquxdTw
	 z7G18VjBPKimiWn5KP9+xJ7E5Ehg5pqTkag7lJiBdEzcSzr7b8pinlVakQpX+Fz1DK2VK
	 VcSYWY7bQw5XNJUN3QBkSo4Usb935UNxGtTt0HsDVPnoXG0cLAl2NjI795TcMx7fwyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=UbDgnTOyLPG/4woOT7RPEKkM8yyPgzs/qE+LbaOoUyk=;
	b=s6sgzwpxa2vDFu46dGwUuPjwH6IDE2kBx+mdvD6g78/HbgpQU6UInx4++AO3ZMtSzSmY
	 VvC4QwG14t2YfnqxlvGWUTbffniESF689Q2sS0v8Xd1U3+4KoeWfH6lcuXZ8WSSLREocj
	 n41el1DnNnn/Dm8BaEn2896VtciTKKo0FrUZyHxAJAswfmtkpl5TdfvLLxVTtTWOgiYBd
	 AOz/M6ntKZCPH+UDb46tm5wlQ/BZy1JlntFYI/HYHAxNEDBPvc8r3Cv5XDf/mAspzjhcH
	 ZY9X6s16+iWKBqE8KPdOhDdtkzM49jKWBfj6Uciza7+JVmFitDUvOq5/j+/dhqSKqpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy5yzhjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6775460A2606
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6775460A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy5yzhjC
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso101141966b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:29:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499754; cv=none;
        d=google.com; s=arc-20260327;
        b=apVgAkmW3skaaZ7LEBpeDfaxLG9o2z7h7SoiwHN82otvrYl776/Xv6uX0YKG4ljy93
         8YUtKikSLxNXZPAkIAh/npeTE79y6xuJ7+uXytxzMgRTWE7eoGLCIvZV2FcGxc1XE1Ud
         ljYW1q+AxseiPIm8VYbaM4Fp33Z0epSytcJOpTdqjhTHkXj3iPe48THHhpNANpSqoNJI
         R9E4NsL9aOZMBuYYSqYy22/+wSkN3LA/F64HaOParTOfL6N8gkf0ndL9se3TaLuP3s5j
         asWIkoxs+Lw7Gp1RucIqgNsnG4Cw5cWQ5XDuXzfxmT2AdCoQI5mfSYfZTcve9HkNvHoB
         wdNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=UbDgnTOyLPG/4woOT7RPEKkM8yyPgzs/qE+LbaOoUyk=;
        fh=BvjK1ZLoJl0zocEeFmPVgglwi11ULCyuTneLlDn3HCI=;
        b=Fkd3t3Q3/VHniG6K6nDidzwuIhaP05s5d1D67fD2K2awVNkJc0iGk1UhBv8SWU7ygz
         d6v52ngQv0kudvUEuRvqMxwxcUn/qSm9hngnKD3wApG0h5UccACRKkwdLRrbqdTjB2z3
         3mc4N+owSk0pLPy789aMluQ6gt5kGAW3vs04b/uVDETAa7MUqHEI8OrYaHjdWgpR/Uw0
         i7tAXeY1ghSsRgsQdxiQWpqHqeQUXBIsbFc8qvWCY7eJtMVTh+5NGRrOnz8yWoI8TvuZ
         HKipZNjq+NbkdD+aX3/t6ZTGRhzKDa3jqojT4n14gqICJscpT1KQXdTl+AXsfN3sBU9V
         zL6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499754; x=1798104554; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbDgnTOyLPG/4woOT7RPEKkM8yyPgzs/qE+LbaOoUyk=;
        b=Xy5yzhjCjjT2t7Sbcq9zsSkI6rQ46GblcRV8tCWhLMNGi4+0gcgxYTgcxZXJSywQtc
         XoMeKqG9Po0Q0eazsQfyjYARaB+sZXbMhL4FUpKADUOPWTwl8H04jmjCCBYh9epkFLrE
         G/0QVZSg5UO5LETYw/nqeiv3YaXSJQHRGvrQb9TDD/kKvgFonFJpH8KVUMMVpoCo9chx
         OTi6OR1CRYIf1r+4V6svEpe03S+BdWptF422oyMHEX7EfnL8UBvx/+PhBlAFo8NFPtU8
         0IY/HB5C5kzWnuXChxrA6B7CbVNG60YHRtDb1SG1WwdEnHmT8NTxmyMLh6bK/PHJRb7Y
         LG6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499754; x=1798104554;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UbDgnTOyLPG/4woOT7RPEKkM8yyPgzs/qE+LbaOoUyk=;
        b=fM4IqbO+TaZvzcixuLqsywtOyaQIzcxOitoT7RIruZbFYmTJolkfTy2sqqi/ImYPEh
         WW+2YuUG8ygPVtLF8axhdP6MXN3D6wdz48kCdBRw4/VfFpLfiwmm+jsmOn28C9jDY1H/
         ZRlXEoE/uZG8laLdWQf3X8PPaPTAJysay8ToiHU7PKzMDDsY4ASwzpnYUyysLTiBDn0R
         TCKZNToRKINhsMaQgpvPtSsf0rSS8EbffFgfITzgPb70SkzPoLvEFOUciW+pd2A41nA6
         cAqhRtuDxN/GZgWEGNMrMxC/rspM32A9EzXL45bE7vDTvma6Rr7+NPYDyQRMm/miFt+q
         2/dg==
X-Forwarded-Encrypted: i=1; AL+hErEWyreIX4x1z10QmH/B2YxaVVAA6q/eT0TcdntN1hdh5rvBDG/qeQib4u5deXBmYw0oHyY3NSfQl1vUDpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi92mqDVzSWkvZtGV7THPZ65PTEnNpneFi8SbjbX6LdXAsMjLC
	nAKmDnRZOFnjmZXtE5/R1xbCrvYlUVnsUFnRZVz5fEEau1B45E5nJEx2NzXVu6xZwY1ZCblJf2a
	1hcgs3ccCxLOp8EHvy2mRZSobK+QyOFk=
X-Gm-Gg: AZFdTZeaDrrjoxUQn80rlJTqYaZ+oBK7M3ANn1gkjqihgY2HUqGmZn8xOPeOPk6Uhx3
	dVZ8GQsRQass6HkCQINyCDV0n/fPd3jK8ng7oFMXimBKtPhiZPJjAAkRCo9GsZ2ARC439iM95w9
	OuZatAYcMS6iFN8zoyKoWXrlu4+nTC3SXzBcmcoRAOQu5m7GPXhV+VKlJf44Ngdl5OQhtqUfeNK
	jwl2i5Qvg6T5v2Zsqakg2UsG/EEwbawGUyUKdPjdGMZNBLSJ87BOGBHZ2UwgOtbm/SfGujq8OcS
	eCdFkZeP+7h+78VkpW/MdIy0Rc/Nato7aJHFx6Dk73CjFdc1/uU5R/qnHDV9Lb1YBwjXcBHs7gB
	3+q/u9AehEKbzMfzaCl0K1z0SR0dPFdWJBD7vNRE4yXaRqQjfUB29VFBB6DFTKea1MogQzAjJ5x
	/qOMWOWPLbkEJUX9bnC2Smc4rWW3NW81JB1dCNdFJnJmsXnvF8XrdSZNSiLEP2cSjw9MenWtv4W
	mc=
X-Received: by 2002:a17:906:c14a:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c56a3788a41mr79970466b.43.1797499753718; Thu, 17 Dec 2026
 01:29:13 -0800 (PST)
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 01:29:12 -0800
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 01:28:52 -0800
From: Wessel Pannebakker <w.pannebakker@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:29:12 -0800
X-Gm-Features: Aa3M54q13YilcvZqXOjoyzhN0E6AqmEKgtVGxHi1XvsvOm29MDtNpHO46W0_DAU
Message-ID: <CAMsnJWxcaqvcEh3E3OHQ9_n3ioUSW5gsfxV0oo0vDci23sGXnw@mail.gmail.com>
Subject: [PATCH v2] seccomp: do not roll back a replied notification on RECV fault
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Andrea Parri <parri.andrea@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If SECCOMP_IOCTL_NOTIF_RECV faults while copying the notification to
userspace, seccomp_notify_recv() retakes notify_lock and resets the
notification to SECCOMP_NOTIFY_INIT without checking its current state.

If another supervisor thread concurrently answered the notification with
SECCOMP_IOCTL_NOTIF_SEND (or SECCOMP_IOCTL_NOTIF_ADDFD with
SECCOMP_ADDFD_FLAG_SEND), the state is already SECCOMP_NOTIFY_REPLIED
and SEND has returned 0. Unconditionally rolling back moves the REPLIED
notification back to INIT, discarding the accepted reply, handing the
same id out again to the next RECV, and (with
SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV) allowing a signal to restart a
syscall whose reply was already accepted.

Only roll back the notification (and complete it) if it is still in
SECCOMP_NOTIFY_SENT. Plain SECCOMP_IOCTL_NOTIF_ADDFD (without
SECCOMP_ADDFD_FLAG_SEND) leaves the state SENT and will be handled
separately.

Fixes: 6a21cc50f0c7f ("seccomp: add a return code to trap to userspace")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com/
Signed-off-by: Wessel Pannebakker <w.pannebakker@gmail.com>
---
Changes in v2:
- Re-sent as a standalone plain-text patch without Gmail web composer
  whitespace/line-wrap corruption or From: name mismatch.
- Updated Fixes: to 6a21cc50f0c7f and added Link: to the original report.
- Noted the SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV consequence and that
  plain ADDFD will be handled separately.

Tested on 741be8d29b7e (v7.4-rc7+), x86_64 defconfig + kvm_guest.config,
QEMU/KVM with -smp 8, using the reproducer from the original report
(run as an unprivileged user):

  unpatched: ./r faulting 2000 -> 3 re-deliveries after a successful
             SEND in the first 3 tries; the target's getppid() returned
             the second reply (2222) instead of the first (1111)
  patched:   ./r faulting 2000 -> 0 re-deliveries in 2000 tries; a
             counting variant shows RECV returned -EFAULT in all 2000,
             SEND returned 0 in all 2000, and the target got 1111 in
             all 2000
  both:      ./r control 6 (writable RECV buffer) -> 6/6 clean

tools/testing/selftests/seccomp/seccomp_bpf gives the same result before
and after: 139 pass, 0 fail, 3 skip (no CONFIG_CHECKPOINT_RESTORE).

Applies cleanly to v7.3.9, v6.18.68, v6.12.122, v6.6.165 and v6.1.195.

 kernel/seccomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/seccomp.c b/kernel/seccomp.c
index 3eecba5ccdef..e89796d13f26 100644
--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ -1614,7 +1614,7 @@ static long seccomp_notify_recv(struct
seccomp_filter *filter,
 		 */
 		mutex_lock(&filter->notify_lock);
 		knotif = find_notification(filter, unotif.id);
-		if (knotif) {
+		if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
 			/* Reset the process to make sure it's not stuck */
 			if (should_sleep_killable(filter, knotif))
 				complete(&knotif->ready);
-- 
2.47.3
