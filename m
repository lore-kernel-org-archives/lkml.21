Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433211;
	b=ie49n1MWtdMT/kFVP5i7oXR6Ae4geuZdQnRak2vt/yMsVTLVMk9EGFCrZOE4nQ5gZvfg
	 Rvixq9uNHeBbyOaTjxK7mqzHUWp7Dpp9ZGgy2TkaqEuxH2tDOv1rpxcmYJ523VRB4N4TU
	 W07lAxK8x5HUnvn5ndYa1gvVB1D/MYBJsI/hI9UlORNCtOXmD/bbUiD3MDneLUsgAly6R
	 Udzr49P+hQ8vxHCIA8pwZNaJAn65VIht5N56376DnVpq9073ycY7qVdys3siq6mbOx5sk
	 KMZXHaRi0I5BG8vfpZLXhjPE4OLRLw41ZysXgZZ45vQqyVHiR0Lg77XjhGxmG83yr5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
	b=YJsm8q2X52yRJirZeUnU9Sx8ACK4FNdh1ob31IDqaW1Brhu+vblpiKo6OX0EhWMU6RRr
	 /7CmlAz2SjyhhASHgi+GJO1zJ25n6vm2mZB5jLiGKsvblYEwsiMuYJcr62y+03RnNDgxh
	 5u4vA2jKIeGsDTBUIAoo0bbXHKmsN8oFsCT3RPVLtSW8Wo+hdsoV6VT2HLC+qxzC9zrGe
	 wHbep9P7sM5kTUKjlJGz/MZdgJ+4Sss5pGAqOGLLd/0zM6Ojoi7OteKXiz2a+2LGRKjMu
	 TPoJji6OZLbzMSnjLgxbEw6sxoGrUX3DKxtZQtVtJglEyMCqNkmCiax56dPTX+1wyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ea9zN3Cq;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDD2606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDD2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ea9zN3Cq
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b22635df33so20357241fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797433209; x=1798038009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
        b=Ea9zN3Cq/63ypbzOudrsImtw/YWHaPZ5LKzVlijjb8S90/6InGsVZhFqpsmYhFxp34
         YFIYi9soDElt12ODdi8xvJCbJo8SbXwnALK44B1Jg2Br28YvFrBEo5wNiyKdLON6l0Kx
         xWAF7Mu5S/szw2JPrEKloXXFG16MAvX+8tAlRXagvBi3gt1A8lhLCRR5FzIoKBUO3Tn2
         HCfLNOu/yNjoZtXGLnw/XSGBSGctrzOr9M8p3FZaGEHV1RaraZpKQcvaFEQe5Jp+ifXE
         +Qy5cau+fY9Yavxb7X4hnl/5vjN/0tmRIvrl5MgceXwH774nd8O1SeF3EI3cDrrblMZP
         D7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433209; x=1798038009;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEV9D39PYRUjegU96obxjMRd09e0yASKk9Mj/wo3EoA=;
        b=gRq6hDn6f+qTLCeSckcsyEP6bPGV1Nq8t/BU0STFe938hPXjT820vzb06xNOKSMdac
         dqCBj7X8ZEdTB/aTJQrFzNHLG0Bjr2Ju2xFXF+1R4E6ZD3/GKC69fusIB5oQvCbkFty+
         7g0yruuyCY4cjQgXOqUfRyBaLGHU3V6LAXLI86jL9nCIyrjqrwVJcttO5v8riJaDvxWX
         rjbyObfdUDcidZE9ma127T2cGhsh+8bxNrBCxFkrrmr1aN14vyatfY2onYbphfAu9l4g
         Db/IgJI1FAsjRIH9J60DA+8uHXVTYId0jdZ4NMeB0Rtu02mQTFnl8EHIPrdJclv903AJ
         mw6g==
X-Forwarded-Encrypted: i=1; AL+hErFenBDP8+YGc7rJpi2EeK2SyduOizyfzpRoyYhipS15eDdO4/YX+mPoP+Lmg759nRMEZPNjNXMuWyZc2C0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeCdCNzcVRwHlg1JuTxYHOrgktlV42gya8hDXGP4RW9itvF4S+
	RGiOAs6T7j0UT+FqntpEcQ941bm4vl+nH/dKjCmV9/3Iw7z4BbbyYedBtJBr3GLm/4g=
X-Gm-Gg: AZFdTZeT0rWWqiAj3bqPMTEYjn9lTlE+FS6J0LvT51MiJ0vhb20AE8jNa/kwFnqmAgp
	Zw34CcurgpMLYMPla+KhosLBttdqCyZzuaIY2xQ2bL70XgCVJxDpyLlVs3rzzjytYz46+J5f4Br
	eFNosEdPm3XFuzlJk/U0eiqJMcYNUJkExIhIKC+jXJYRuChy8l7wL4oIRZ0TuVsN2d54usCYTT4
	aoQOVj3dY/otygmcljIrWDL658fIkmK6M/itV5iIqbGYLoCxTDSS9CGjw9YqDO/+0eeLNXqjNTz
	g27yDpMiuKHGLX0vdzL2ifti3wWEP2d+E4iJWEQlRJphaohdg0woJ8PYxOM9UlnC1y0NnKnYeMS
	OQDDnpMRwqk2bXhvnNTwBzvoAnsEi8lh5eJyryu+IfRLwO7uFrL0Q46quNZpgdVUxpl0Dqqi/7V
	sluDLlDPpYun6K6ImsGFpj4DEHXvJQgrMk4WKwNSOZ9xwXBW9v45E+h8/+Sfz5lrXoEyiFB+LBI
	GectIl4sdYU/wDryhRbCntRS6MJM7DvdvRQhT0sO8PJNsvXybxf7Gb265rmnPQDhzV1AWB04tud
	wpNl/PzptIS6CU3OYK3Buj0CALQVd4jfBRriQnuOaYSOayZs27ypR/E7IaAf4XaM/oTA/HG91jo
	zRCd6+C/Z9KY=
X-Received: by 2002:a05:651c:a331:b0:3ab:3f1c:c2c7 with SMTP id 38308e7fff4ca-3b9c383d379mr9971471fa.0.1797433208837;
        Wed, 16 Dec 2026 07:00:08 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbda81sm7239241fa.8.2026.12.16.07.00.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:00:08 -0800 (PST)
Message-ID: <778fa967-183f-4c62-9c73-73d85f6204cd@suse.com>
Date: Wed, 16 Dec 2026 16:00:07 +0100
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
Subject: Re: [PATCH v3 1/2] module: pass load_info to try_to_force_load
To: Chao Huang <958028483@qq.com>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, bradley.morgan@linux.dev,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 huangchao@kylinos.cn
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <tencent_C95831172BF4708FAFB5B15064E46605DB0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 2:08 PM, Chao Huang wrote:
> From: Chao Huang <huangchao@kylinos.cn>
> 
> try_to_force_load() can be called while checking module_layout, before
> the module's struct module layout has been validated. Reading mod->name
> at that point may use an incorrect field offset when the module was built
> with a different randomized layout.
> 
> Pass struct load_info to try_to_force_load() and use info->name in the
> forced-load warning. Update the callers to pass the loading context
> through to the helper while preserving the existing taint handling.
> 
> Link: https://lore.kernel.org/linux-modules/sashiko-outbox-260323@kernel.org/
> Signed-off-by: Chao Huang <huangchao@kylinos.cn>

Looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Cheers,
Petr
