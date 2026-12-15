Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330692;
	b=ClOQ//g495HtMB7OIr5Ph9y2w6oFCg3qETPDyBupDiWizsfxhwWrhqWn6fScdyh8d9j0
	 jVq5P9YVFeRyKlxMi6cYvfF3x3cbzAk9KI4+d2xF3mxECrJ/Tn0AnHrP+YBw9wqnHv1dO
	 OhcT1o5smEVlZ5nWl2cpUqQ1eCVO7TNrGeJ0WmPE2TMNiKNL9t8kG6LF9et1pmgAefLht
	 2x5/uW8OxTY0HUYcktezJHk1nlL7w1qvKJcg71wlMu6rUeq9qZCFq0gJn9Um00pwcwN2q
	 LUQrxGVuTBfuGr89hcWbAr5rKwLAnRaYKXRdrLsiLXtcRviSSitNwRquVi9pGfqAjvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
	b=adDlTUK456VG8N42z6GLfqofUHcZH+Ien/Uijkf/73MMKavmI6OSWq+tUymlsSFyi/8L
	 yKCyY/FcydE2l8K7SPC6uoM5UwjW08sDma9lB7NsN17eULJJD5FmyDe0rgcDCx1XcTMRr
	 r7rXqfpZ61LwjuVPZk1vIyoZ8enmKgCaEl8pCMQ6/fAwrwzrbsYSrNyjAW1NbMI1TIhUM
	 br/zEXSpMmS11QREliYmOGa7/KY14BIMzsutui9yR65jFdpNVy6qy3k4lHvfOC+boKiyp
	 LKdhCDjK/ckAFDzIofu3nNllAq6Tl7W3S6NCSObTSJRGqvUUgkK8BMIkUE+kxK05vRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjsAH57S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802D5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjsAH57S
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so569561a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:31:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330691; cv=none;
        d=google.com; s=arc-20260327;
        b=p+HZgmhhQfxVrRCKZwzRift9L7PSoIzFvqmbTyeD6J02gmWE6q/kZUqa4JuLPDWByM
         HQ7byCKXbPWd2obp8+nvmIFmG1LHanappkeyixizKqTQ9iSvgIkmTDIxBxuF+a+R5deo
         crnjwMDfay0xnJwQdNEYW41XxPd04iuHtvo1RJ8H9lGRHdSSVe0G9jJ4drCDf/xTJzHD
         WeJbFBva9xEg7xNvUjjB1M9lLgXbqJrJJWE610UtoIIjfDYiWDfP2WGJt93qm1Rmp6FC
         7E8G3ZOukmkW8IUMdwJng5b5efsi3uDAV2PqxN2YIYWHCwITB2UrIsJ62ATnlaXmt94J
         kndw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        fh=/Yz1OZ9aKOdBZByg6GsT+ziK5s0uDhVZIv92/PtVNV8=;
        b=HM7MDLhy1320XQHeLQMfB3obEu/dW3kIIaAzlLi5w0DIWQ4/cclN1IsoaerPTKU1I5
         StJgWzV7sLLIFkeC8QjxM5KtBT4PnT+a2768ig/Pbke1Jt2OMI+1QFF1HOPbhCaPtXUU
         u/U6orUVLQNpSI91R+gxJXOeJY9sZURCu9OAgEXo3cLOvEPc3TTUb9Zq3BMKdIAfyImG
         3XmDmHgKWMhmEDKcJMMRWOTleTd+hMPsmh2H1g3xMEeRt+9t13rWOAXCwGL2E7OatJe7
         irNZwdnly8Lhc7Kqcxn2gBrWIeHeABZW1RNG50l6Sr3x11u/+bHc9TPnBEvdUTOwy6nL
         0wQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330691; x=1797935491; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        b=IjsAH57S7h7Couy/LTuMV74gOdIuOf7c67EhakxY9E1hGJV/iXPyigdif6ZSabXYpY
         BOg1z3oNQ9hvzUnUC1yL2MalI5f1S1ztgjkYmnKg7F08TS1yW/nzljXXzN+4u69LcJqp
         MJfGZQ+vvxaQ/nYvHtVmzEggquSa+EOr2qNMfMfWmK6BHGz39H3kXqmmZQFLxpEaDVWR
         mD/a+x2JQkq1t8pmzx+Ec7mQM8hNZHWkUkC57IA6t+Z/okcOA/hU4IJQAl7KTZ5y93Zi
         jQSLvAv/o88h84aPkKPWPTl3qSrlBNX/zF2FT1+8D2v4OXNQluuZEzDhROQxS2pmPk4H
         7uvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330691; x=1797935491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        b=0G2NW3jz7vkVMK5P5yywr2T2cb3qFk0H1T2z6ou3CCi8LVWevzMQ5g4dut7yYmyBCB
         UwChyLWuoQmPU3YTfHKoF8nfe20bfJKwOa7jFCWb8NoT4ZL1gfoosLz1+VeHiPY5RiDF
         tSkfdKOD8/LHmU1UC3axWBl9Z1xf19ijD1Cl10sD8oR87BirW/QtVSPFuAiggupVL2n6
         qO9Cmyrlx5z8b0esaCpNZQF9XUtIVAOXmh0Kns1Jln+D+Y5gYHycZhzFwRbjccLtKJnp
         zRSUb9+UwTg5oycMNby177eMHJjiIARz7Iv03TpUem8ICrCp7JdzIOHwqlbxiWEGU8iX
         3ivw==
X-Forwarded-Encrypted: i=1; AL+hErF/WMR1ZL8smmTYKDhqW8l32jSJ6Qa8TvITqL8UWgOlurWFbdeHAJecbVIVfedHN6d47XDjXOPGh7IVklY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM6QXXmRv+u8SMID7g6+2PgcW8HVVU4WGTzpiudlm/L2VpxfPV
	PcljgYBk0KlzWrvmGhxtOKDvfIMLg6PRCqUkcWNxA2UcGAf2pntfJ3F2if2NiSW93PcIHQxIm6x
	P5pFdYeBODY/NqWvsfbSjohVKXz5/0RA=
X-Gm-Gg: AZFdTZcH5MYF9aaT/KVsFxZrddqlpQgOK4+HoHPzKtfOuBLQ/YKr6hpO6t3DCvz9/Sd
	FbLYEqN5vLroMNgNfw4jYzmtoXkxKNloUasHfrY1OKE21oE9BMvTSJFXkFiWYtnrATz973P+VaP
	8VKypdJ5ewPp3yw5J+eszyXO6oKYfub60SA98t6redveAZyeZ8zBomz5PutksJLTOir9mVn/xHS
	TM2X6mEKraz8BflhZwODuRVhWUdk0OccXvJh+iaMk8/G0U3z54uy/gleTyYr/lMszPNdhkKMsdb
	vcCE7nsFY4KTnhDQe9cNSRMQsKlZ//c56gzedHtegxikgm7bfbex36+ZQ+i4tpSAXGjtgO3FaVf
	vB2PntrSDS+3QpRf27oX5Bj0Nn1ibboTocs7JAI9PXYg6n9YgqUS8TRDX8thPSVbdEsWjfYvgnW
	A2eRyGrI9FYr73QRdYj3XhWC8g+RVU5alFi1x2LD3VaXML8gBLJUW+6ypdzfrW60sEyKYLU2ka6
	t10
X-Received: by 2002:a05:6402:c46:b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6c3c5ed522dmr4531540a12.30.1797330690662; Tue, 15 Dec 2026
 02:31:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
 <62A62817-85AF-4A7D-ADC2-7908628EF3E6@linux.dev>
In-Reply-To: <62A62817-85AF-4A7D-ADC2-7908628EF3E6@linux.dev>
From: Wes <w.pannebakker@gmail.com>
Date: Tue, 15 Dec 2026 10:31:19 +0000
X-Gm-Features: Aa3M54ru76p_5XHr6vIbHAaKglWzUxk8cQZsXVIDDZUyYSuyIsE12HBFNYxaSTw
Message-ID: <CAMsnJWwE9ThX=9YW6ZOQ1xrnnFD86qq-z61DuKgLtg85D8hdRg@mail.gmail.com>
Subject: [PATCH] seccomp: do not roll back a replied notification on RECV fault
To: Kees Cook <kees@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, Andy Lutomirski <luto@amacapital.net>, 
	Will Drewry <wad@chromium.org>, Andrea Parri <parri.andrea@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If SECCOMP_IOCTL_NOTIF_RECV faults while copying the notification to
userspace, it resets the notification to SECCOMP_NOTIFY_INIT, even if
another thread has already replied to it in the meantime. That
thread's SECCOMP_IOCTL_NOTIF_SEND returned 0, so userspace already
thinks the reply was delivered, yet the same id is then handed out
again by the next RECV and answered a second time.

Only roll back a notification that is still in the SENT state.

Fixes: 6a21cc50f0c7 ("seccomp: add a return code to trap to userspace")
Cc: stable@vger.kernel.org
Signed-off-by: Wessel Pannebakker <w.pannebakker@gmail.com>
---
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

Original report:
https://lore.kernel.org/all/CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com/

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
-               if (knotif) {
+               if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
                        /* Reset the process to make sure it's not stuck */
                        if (should_sleep_killable(filter, knotif))
                                complete(&knotif->ready);
--
2.47.3
