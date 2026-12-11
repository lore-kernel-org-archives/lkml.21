Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975191;
	b=JhS4BEU8i0YOFDfAkjUc5ugm2moixhsfql4468l2UP5wUEPz5DSSaVMXZahzfVQHkOUF
	 8rX9atlO92Tk3U2bFFLj+Fetlmg3NY+1yov3viLvsKNmH+7ai3UmMmYjC1akKqD4OPL23
	 6HWV3xz3Fs1UqkaNIeO1+qOoQAWH/x5Lr9Cq6nJKkKmmXlrWMKJqfGiYmGQ0mJ6jttXqD
	 /AhS0EasD77h1P70NIANMHCh4QZk1wNPCRQASj52U8xHyqMfQ4T16/zEmXQrdO39ho2rv
	 q8YKVmJ8ul8prNL6lCmmfs8mEp/A35J9NTcWSXFZq3DlaT3iwX72irhzD0xLkNJl8iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
	b=Iud6IrVNsuW+4Y/Un9FelU6ztT6R60he8nyDq8UTcf8wVxehzXC9fmKYuF7HwoZievKY
	 kAT2uIiMqQkeHkCCOy6B00TRWgV3a/y5UPGTVBt+an1gZaTjSxhbKEPkUMb3oZyF7YiE5
	 P3ls+ynsOvQKnPye82VRDbTJPNjxJrAsu2TGEvvbdhZFWo6QTtfPBmo6V+EhWD2mruYym
	 g1bk1a5h8zej962hUG+SSly6ctJTL5fA06/Vu6CeeZu76TIJIouioIIOlqBvGLi/EYfeg
	 Lh4oH4PVPHly4Qz/XZcqz5gG6LoUmpbU7Ld9YJvKMfXJpAAOKR8jkq/c6ifzlxxJm8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB77606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB77606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so376381fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975190; cv=none;
        d=google.com; s=arc-20260327;
        b=rC+ES+4RCrOZb15OHIaz9nwttnE4tLq0QmbncldQTjyVKu76SBPt0dNN9qAU1T3+qE
         LtYjgsf4j5jLD/bLDjMWhHuc5aRtk5dd5NXJ0N6Dsv5EnRrX+h3moUJTkrZLCw1EgWx+
         F0Z1O+s/nPFBZlHEF62ZVLd53iLpDU27kQqIeuiAewl1GJ30XPwkkAOtZ9vQ7/rytyMM
         qcl5HB0nfCbf3mnS9youKjSs+LUpPVO69mnrKMMCg/YQ5w4iK34zAitvrzrR4Ju4fK1H
         DV+sUx6b129xm+O1e5LRlWh4Y0wn2MO/ihO+j8W3g8X/UXFidRGEasMovtFFfpYW6IBf
         WMog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        fh=8dvp0SUzSkGM/dLXrcAzGlUARkqWdG2nuGckRtzsxuw=;
        b=acucP/+3Oak0RWH3KKfEHWVsx4ZEwa6sPxdxsFopINAmzU6W1F07GYqKtpJBnZIHJO
         fOo7/iXMPytm5uR2VeEgOqcR0u+ZQKh60/MGqcVX+Ae+I/3tFeB0Ycn2/o0azTrnZhdg
         eFAUcevtwr5U2e4k+QxHbvROAg/q3h2xtVqLYWc2oajc/UMW+xEt1jRcZJtfwLJjivwD
         E1wAVukl2QRTm24nc54C1NRLufyLhvQsh+zTQgH09IqstlFLju0CFW+am77TAzdojDIq
         qWPghIcp0N9/yEcUHU/O2a2Bs8KRh6DpSqQ9yWDhIOt1frEV2oxVW5s9HNoC8HUCEnwT
         c6xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975190; x=1797579990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=IyllQYKFMy43a+GqFrLhwhf+RO/c9P64Q0AcreLeCUzE9K4rxfWa3TfzYWj0/gKNJM
         sgCIEyvBfZ6fiY55dGMMosZ0AhqFZjdWNmJaTiv6sRCRruKBK8JipRXnpB/I86A5NX8r
         YGzPhRNOJSbD4OwHLPpi0FRcmAMZuGEV8PKSnL6yh6ZLABRj5qMH1S08d7T8h2zNS7Xd
         dDS28SSA5yEadbiequuwR4tdpeaI4NleWHWK4pPyNuaSoqlZUrfeRrv0+IvgBE2PlsrN
         vi6zQM/PvgNuj35CCRfRtTvwOVFKO63lzs9FBjh2N/NIzDTrfntLnz62VOsmZA0vF9rT
         o1Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975190; x=1797579990;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=FgH2LM6mTz7E5ZmnOKBpr5dOH89Nb+FfsK8edvbF8buU/apdP5zaEGUpiUHoE9WkzN
         rpo+SH0LDGZ+zv70txZ1lwbIeSRO1NJCsTSUIjznUO4uaGdduYamLy+v6bVS2PERGquY
         67VIsPRZcb/X64Wsoze5RHbn8plmURz7oIhe8oXdpGiQ5srvDCd3EDfgtMywPvcG7QL6
         sLsa7CXv/d/QGA0Qr9rzuJvbaQ0BgVRZy9kv9Wf3BewD3GWp40T7rwFVw1QppxSFASsL
         9g+KgFG4nOzAKBFPprFgGx1ND9sAseCZzksuBbB9Th2x58VX6FELF1sdOgR+ILmttint
         BcKA==
X-Forwarded-Encrypted: i=1; AL+hErGiIPkoRMeupVipiEc/7tcoxOsZB/LX8F8ujkiOF6Qi4O1SkIU9I/Bjz8P4KRxnemWvN8emPhd60M21Gfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WJCmJO9BPWwUmtLChd0G78fvf09Y+YYaJu3YfxZ+kx8kWl2JJ
	t3YOAzbqhxsR5UQU6P1nK4djrucWmL76AsTWEoEk75WW44uQrQrc4Bk6OzyO+cDqE9ldL7Fu3uP
	5crxfyE7s46vRnhpXDRdl6vnt/1EelHo=
X-Gm-Gg: AZFdTZfALwKEq4GNbs2nYswXu3vVesBZTnfBySz5ROh6Fm6x/SgzAErKZ+ZBBMc8SAt
	mRNTrp+b6IUF5S9vPEVbAQUsGcaIq3jp4LpHEPUdtiOfJfO+LZiLYNb0w+mOvQz6EctPBA+br6g
	ZxVadXD2VKDuZ0E0G+OQFH33SNbafDBQ7WRPNygASlLYII/qmdoD37kg2V359Sa6oBui2qIhEv+
	EwoRX9ihlBL3Azx/VdBY8tC1EY9/vhKEjziLxAN6jEyMqVnflo8+OeH12qdnTEGiWLx2Ou95UQI
	3raW4vSi6fCoas05+LR8GjO53JCzCglwkGXnoWl3oaH7JrHD5mAK7jiCu0fwSxUafFhwE3dQL83
	ADscu2KY5Ngj8eha8jtCLuVZxZKobP3eyUeFibYQp6p5SsNAgkhrr7MjdiF+k8T5D9DBkMy1ljD
	RTnVAZbbj/zEG9ZiqHBCXVwkuZz+1Cuq5fO76Z5tNnoqdgdigUBZhI
X-Received: by 2002:a05:6820:162a:b0:71b:e442:ad56 with SMTP id
 006d021491bc7-71c4cf4fa18mr1331655eaf.55.1796975190421; Thu, 10 Dec 2026
 23:46:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 23:46:19 -0800
X-Gm-Features: Aa3M54rCcL2OsCbleTPJWjVZHAkOBzKsUTJqr_ImsoNduHrYyH3G9XkTFUKgTKg
Message-ID: <CAGEkeHdCjUngk8mc9uTkux4y=xWVs-hM2c936M-Qo94kX7kBPw@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: gadget: configfs: fix ext_prop race with composite_setup()
To: dreams200260@gmail.com, gregkh@linuxfoundation.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 22:25:08 +0900, Jaegyun Lee <dreams200260@gmail.com> wrote:
> composite_setup() answers the Microsoft OS 1.0 Extended Properties
> vendor request (bRequest = os_desc b_vendor_code, wIndex 5) by walking
> desc->ext_prop and copying each ext_prop->name/data into the ep0
> buffer (fill_ext_prop()). It runs from the UDC's interrupt/softirq
> path with only gi->spinlock held (configfs_composite_setup()).
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
