Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184756;
	b=B5ST8F3HDWNt/1UtVsl4k4DJumpuBzH9vRJkGpoWNQY9Jsx232i9bjpo0CiEGyicEYgU
	 r2HpBWSPuIiNInfAk44mjwI3ZeQ5VDqVO332Yd8FZLnDSd0RXnl0t7BTukw3CA7/5Igb9
	 sGzpcrfN42UB33uVLAByONNTc4APQoPUKI47Hw0UgJxQINBI6O3y7qiBmp67//lGN8uCF
	 xqVgA4uLbA5WNN9vYVT2Rn7wgwG4JF93U4UL3krqXkm3HEJ3F/9xv9pw98ZcGAOWlEjhF
	 Zoi4CffM2bA2SuOJFNA7b3qicBv1tHzvXS56HVJKf+sKvC1ys8N3tgo+87u8v3wPipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=qM6A6XAMNZd0JcyijNl9KwqTpm0Sfu9hGLbzMuS0kXj5azzUPRT28C2qJl/ZMzszwQ3y
	 veAfZ98LvddGLKhbom8k8BMArxkMqH43RFnlNRTOPvcB8z5HwXWJfm2ZCsNXpaQpXnv92
	 CWiKCVu6M3w2CVXcXTqXKJacMp765iejlAoZsaJF//+bvj/1ntKz9WivYjwp47DTtkTqO
	 qHGTS6tf8byPeAFWBxIcH008qBSXmEoWdQAz9Orqq3bz+tiwB455R42UDGZ4LxlSpbW3h
	 9KQUc7wM5ToW1hJM8fLel4J8QJPNqkF4U9Cib6ZCQ5pzfjUiFeuhzoegybSSwNfTFGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1312A606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1312A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=IfU4hiA5MEwk4ZDlUTS738bGrbJt0p5OxdMDLw9l4/sLzJT5g4tn45aT9C41ann7P7pcVi
	+yxOtdq9nr8788g3y5YaG04JADMfz6eFqYPAHhJQPROU22aoIWntbP94iSrJSKGdvRgFC8
	VTj673oYMeZQe3tBEHJh/gABJ9x0dRQ=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-451-zc57brrpOh6I9OZ7v0ASqA-1; Sun, 13 Dec 2026 17:59:13 +0000
X-MC-Unique: zc57brrpOh6I9OZ7v0ASqA-1
X-Mimecast-MFC-AGG-ID: zc57brrpOh6I9OZ7v0ASqA_1797184752
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a589b28bddso1339181f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184752; x=1797789552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=sRxVRCCpyI+a+WKTIuYi8wpYBCqbHNxixbu84JvOAFriV0JgQITG1zgHFg3h5/VHKX
         TgNHsNn5ZwO8xRahV1I6SQcCYT8VRHYhy7eeiUFUVQD+LPvTehykkun1qp317zDEhUpW
         BLskWebQMtYuAOXgdpdTVVqm4irw3/eD92VA09tGHq1Z5GiH4oTYmjGKeJf3Ua+oBX1u
         7lg1Q39aBPxQFuddXVH5uSqEe98iGoOM0enzkb2e7b6nCOjxfHVuXI5FuRcP/Ax4OXz1
         FdNpeFrOmCsJ4z2Uqa/bsEpXKDMZ23bsjg/IFaoI5D9yD1k9h0g2O7sd8rL0C3a99qy5
         ww8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184752; x=1797789552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=mee/ilpj46l8/zq4GHZBS7CdmT2vIfpX1MzMXMAO+M9iycMfwXm6InMoE0OVRb1WLT
         BIBUjSsuh1PI0zyepOzSyJ8qy3sf/3SY4DVUWc7vzi8XVQ53Y63d+q0Jx1/3RjD7L5sX
         A+LuIsMKaIDVVI+qXXFP3I1W1vGeSYgAOf9kHNo9bRZS8GerdYKOp3e9fG6ZFAgcVYac
         XYOQKqcRXXCFZq7ThX5uqEdKWuaVjr7py/UbDMpqDdSFqPivD5LkpkMlOIUIU5vVhOpL
         bbscnpKqh62CiMwEVu77wajHOCnlWDdgdEfa5rJWVyoN0x1Ps3QkNwo0NWGUTkQMDCCX
         rOVg==
X-Forwarded-Encrypted: i=1; AL+hErFLbaSefsRIx7BaqSkXbwrZUvvnPxsuiKG3ApIAv7lVZs8UpVlRVTbL67nYMFDWFrGY2HU2KTfFIP+mb0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjkAjRg8/mxWvv96lEeOXZf1GAXT77tSA9gt/SsQeAFpUCrjh0
	zwxxb8jcWLnY+WLJobPOn9F0CyYkcF6FOGwksysQEa+hJc44fPclN0kzFmDbr5t4hId0EEfWf0o
	wJZSlIqRwG6oFe0wrlOfRzqQtB2Tamd1jLGP00ShLdRs6CaeL9nJciFzMoFeIfCV0jw==
X-Gm-Gg: AZFdTZfYPYjlZEXEtf6DsnAI6sGQUx0O68n0Aq6SProwHxBZl0djbF8IbHg3ckZs5m/
	GTCAFMd/dJ0gxKqPAzc55cx1s2sSGhxdzs3npvf3o8qEuXWdLOfHfyIkYZAGQmVwkcwkQcGZBdS
	XTyud4fXR5XJI8WaIm1MOaNxrABV43vstUTpmolj+dpFhsfqzwx5jZWg77i/iipfdpwJrpDPBIC
	kFquLOWXGKRkBsNZJP+taWIr3Keum9LRH1GI1j+BSE6bLd4Zd7Yd2xwPI72DueR42aRgOdesPGI
	/ShC+GRrU8hRpItCrMgKMnG2s1ioimOj9d6YEBkueUAlCz090fyB738deP3AfvhUgFNWQDN9iMH
	eyzBE5YmfNUxnF1RtDTUk0+D3ph0MyvccE61pcd6B5MVW25T3iomU5unAeXDALfqHG4FkRiLcDj
	Uf5UYtdXRjNSCRs0GTisTEj/qzRLtsC7OQOmtvU3F2+pDyji6dOQ809k7UlIl6i6EjjXXDwpzr4
	WaKEvzeMTUnxr3JmBcBG2dSRsZtFF8eHORQNOKIkqD1IOdhh2y/g0Ud
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274874f8f.37.1797184752260;
        Sun, 13 Dec 2026 09:59:12 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274841f8f.37.1797184751888;
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm3916838f8f.7.2026.12.13.09.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Message-ID: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
Date: Sun, 13 Dec 2026 18:59:09 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +		thermal: thermal@d4018000 {
> +			compatible = "spacemit,k3-tsensor";
> +			reg = <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent = <&saplic>;
> +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +			clock-names = "core", "bus";

Cosmetic: the binding lists "interrupts" after the clocks, whereas the
dtsi places it before them. Aligning the property order would make
review easier.

-- 
Best regards,
Iker Pedrosa
