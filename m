Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764937;
	b=ajciInjHKAexmjbuzIv8KfYVREKnao2xbK9rYqpjUiLUwpkI1k87GwE67IoM292dCFVT
	 dK+oMVrIk29Kvhl7RrlJLxg9umw6ZzAu5JhpYkdDF0RfuV1OFcR2pw3g6nWoaq8RIpnkg
	 niIxkepKTKTNxyi++HIQuVE7f2uVmdtX4MeJEVqFrcmw8jTm/Ez0yCMvoUjjxAtVtBYg1
	 9t77Q6HrhNq5tyuCy65MchkG8a5XQaHgZvVCXx/fpHRdnidBfqfIgp4Nn+LHVhjnfoVVj
	 8+og0p1VglfitFBoBsVd2qTfp+3tJs8sSL4wiiYyoSMUaAvclTuWDjuh8yoSmTyrHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
	b=dY04W4HpPv3+NpcCcwog40Lj8NzYhU5RN9GHN8NMsfugRjgXcE2UPIxv+eReNd5A3aBY
	 8GrTr4DE0yxn6MZhKRrcfovZ0NbhV6Ku6jfQ9MAjTKr4GLA1Hphijs14wAqz9eQ1gM/iV
	 PzExlrjshpamjdeZyBdp+WXzORdXcKjS3Jez5/DyNE/CUtqHTDWjcmiY0Zysc6MArwMLc
	 6UolVnIj+zMgnUIIx4wM5ZtajxDSh3eNyyWj3pAcMCDcrW8iQYzuFEhgPYcc9tt/Htu41
	 Sg5+XVuL+EmXe+/OYDLhz7dQXY05djf2ldsQAVGvnqtUOWRug5kJycCc2M+kJUzQzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btMMfMmw;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF7F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF7F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btMMfMmw
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2459113a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764936; x=1798369736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
        b=btMMfMmw6Uo9M/bcOujZK1RJxNDZrpi+4/NkJO622Vw91q11IG/Cin9Mueo5Y3QWRE
         z/VSXHRGlFL9NArPDGKjsznbigIynKMLOXAYi00ZXz8rkdHNRv9rea8kD+h5D8L5I5CH
         oQo7mfidDD0JXQlOGI+2/+fp8yge+zGolcenCvnCGDBoym/2dbp/fMts4SdlxoFLdZ8/
         +dD4ewQitClUFMA9jBCHnCZ9qHz588OZZjNGJc3/sOmYVotpzPFD21qB+m0D9JO9vJSB
         QXdG0A/6cexWc/1sy3jxoECF97aBe4/T9EBzPScEVDJueB45IQZ9PdIjXTGzWDJ9ypWs
         ZJvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764936; x=1798369736;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
        b=x3LAD7xk8sgqkFTOfz0om4iIvljjh+AZm0EtXDrgtKxDc2Xi2DBvMcMnEMHC3mDyWc
         JAmW3jRHXZVgm2iitC6L0XzQiuzaBFo2VP2QtyACf5pVzThGmIkrTfu8xBxVK+UIyKpD
         y0ZecrDGrJ2IA9j/PI3baXMnPtkNWG2elS4d0N0AIMOjNNQJQNAvvwrrPiw7foNV/44c
         0sRL5fVjKjRRrKO2tLCb3gOXnBDal5DGRWIiKdsU0wV1J0pMBKGoLpmt6DYfkFtuijWI
         9fPJ5VCn1ra4gzVRhkFyY9zf1Uk2+mPKrU1xN3b/xfIVNDDP2ATmvxyk3leTlB6JR5Re
         FyqQ==
X-Forwarded-Encrypted: i=1; AL+hErF1nbVW8QfjpMm1GZ0AVz3NA1tF6FzyF4tcLVtkVUHzvu4HrMPd5RejcLD9hQ1dpA26Zpaj7g6sGFP7HP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA4QY25L5dLlLpnlc01DVQd90qD6Ohh4m0j7gOJt2btIwa4iVb
	luKux4maipRmxf8/vaBLdmCLjwKUi4FXjCnQqnbU4VtRtEjhdcHyeeQiKgTefg/BPAnHvw==
X-Gm-Gg: AZFdTZeSCUxjO7+DlnbFK9LCrlGDmPA3IltQGRwKKGVWE2ZxjzEv0IST6t+li6vJTuo
	NBylooH3ln/EV8Vwi2XEOJgIbxtEE3X9twzb6hhmxGEJwZB0EFCE69X1AzMN0dkEO726ZVPPhPQ
	L/X4ZxaB+kiK4M633iUD3eitxFHe9CUTadTPnj4GWktXLyFTu3FI7q54TKCIWiYFVdLNp3D1hse
	BC6lyMCU7Rx3DndVN6zkc0ITjQKWT1UsDkGt44IEEPXSGgLIaY8UGaOIrVzq+8pKfD+4miPkyy7
	+921Ob0dxn03TUuxSNWhAnrGo9NDjuHUg3ZJRVGWQCR3lPYdpTWEH7V3omVDeaG9yYhyifroPDA
	QuYbtVq5pBjYfCSAk87iJgvAc2fwVxhFLnAlAhEs3UTCjil61FCVzXz+GUbzK1mtJQ2P67dH7xa
	8aLsQIoB6IX++oPqiaKjbxr/XpyY0VaWT3RpNCehoPYxPZimW2oEhG3EwbuV5LlV4bwhpLeCkvW
	c1LaTt1XTgZfzm/akLLI4PQWM8Bth2/zdem0hsGUZqff88PGjFC4tHeLsKpOUbMvXdAyI0NGLiY
	S7fRMAu690Df0ZtDBgfaWNLfuXLqXfKyXGVIQPgz9ggRPU1J4ccxh2nl3Up2jw==
X-Received: by 2002:a05:6a20:3ca3:b0:414:98ed:1100 with SMTP id adf61e73a8af0-42cb7293da5mr3287267637.57.1797764936160;
        Sun, 20 Dec 2026 03:08:56 -0800 (PST)
Received: from localhost ([47.82.111.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153c34sm3161786a12.20.2026.12.20.03.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:55 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: bp@alien8.de
Cc: tony.luck@intel.com,
	stevewong@hust.edu.cn,
	shyckless@gmail.com,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] EDAC/device: Fix double free on sysfs registration failure
Date: Sun, 20 Dec 2026 19:08:48 +0800
Message-ID: <20261220110848.50087-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260813061645.GAan1hTeUc5N4-7odJ@fat_crate.local>
References: <20260714121113.1488956-1-lgs201920130244@gmail.com> <20260813061645.GAan1hTeUc5N4-7odJ@fat_crate.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Boris,

Sorry for the delayed follow-up.

On Wed, Aug 12, 2026 at 11:16:45PM -0700, Borislav Petkov wrote:
> > After the helper returns an error, edac_device_alloc_ctl_info() jumps
> > to its free label and calls __edac_device_free_ctl_info() on the same
> > object again, resulting in a double free.
> 
> This is where you lost me.
> 
> Because:
> 
> /* Free the actual struct */
> static inline void __edac_device_free_ctl_info(struct edac_device_ctl_info *ci)
> {
>         if (ci) {
> 	^^^^^^^^^^
> 
> Otherwise, we would've caught the double-free a bunch of times now.

__edac_device_free_ctl_info() takes ci by value, so kfree(ci) frees the
slab object inside edac_device_ctrl_master_release(), while the caller's
local dev_ctl pointer in edac_device_alloc_ctl_info() remains non-NULL:

1. When kobject_init_and_add() fails (for example -EEXIST on a duplicate
   name or -ENOMEM), kobject_init() has already attached
   ktype_device_ctrl, so kobject_put(&edac_dev->kobj) under
   err_kobj_reg invokes edac_device_ctrl_master_release(), which calls
   module_put(ctl_info->owner) and __edac_device_free_ctl_info(ctl_info).
2. Right after kobject_put(), err_kobj_reg dereferences the freed
   edac_dev to call module_put(edac_dev->owner) a second time.
3. edac_device_register_sysfs_main_kobj() then returns err to
   edac_device_alloc_ctl_info(), where dev_ctl is still non-NULL, so
   goto free enters if (ci) in __edac_device_free_ctl_info(dev_ctl) and
   frees instances, blocks, attribs, and dev_ctl a second time.

It only happens when kobject_init_and_add() fails, which is why normal
probe/remove paths do not trigger it. Suyuan Wang also reproduced this
under KASAN in this thread by registering two instances with the same
dev_name.

> I do like the cleanup in edac_device_register_sysfs_main_kobj() though. This
> 
>         dev_root = bus_get_dev_root(edac_subsys);
>         if (dev_root) {
>                 err = kobject_init_and_add(&edac_dev->kobj, &ktype_device_ctrl,
> 
> is an antipattern and needs to go and I like how you're doing
> 
> 	if (!dev_root)
> 
> so I'd take that cleanup gladly.

Thanks! I have sent a v2 rebased onto v7.4-rc7 that keeps the
if (!dev_root) cleanup, clarifies the commit message, and includes
Suyuan's Reviewed-by and Tested-by tags.

Thanks,
Guangshuo
