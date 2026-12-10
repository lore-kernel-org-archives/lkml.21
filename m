Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911054;
	b=nWJ3eODepnNAZFPi89+t3c3BKzko62rvZC2RL0jjWWkYgYB6mXnJ0mwdnFJyVjCpLwNF
	 wH+LMOwWFpBq887ewUjmdedekptunsTfkIy3InuzafI2fTdrf4J9mN1RdNugNPPujx5Uf
	 u+Qc2JOarQu+O+LkhXKk3S/sH6xwLWB3aWkbIDXMR1B4V024hj3glgyTjMxFfNhpErDKp
	 k2/DGXfGfUT3+5jbk8pfoXECzSHEftq5QW2MkXZG9lf3jVuQJcdCayY6/fxbeOpf6zHqy
	 FIY+1cejYoLLOPob5Q9zY84a2ISpQ6SRIDdr3pmSrjxc+5eE9w0n4rVB/llzv7eUo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911054;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=kSM17Ez+X/C6L+pEa/xkNPj4GtxaV0zeubgaSPILyN4zicaQUs4JUzWnzDrYYCjwLNmD
	 JFONjwkoiP1639aHkjd7E1j0K0Y5Dd5jXuTUMJCDTMEYMdW5vymoYPM1zzn6rHDngetao
	 fTkThn1umm6onzLdJba4aBAm7+peMarlTv/o9NNleC1XLNY89YDvz3CEnU1Q22JhUPg75
	 0Ea1isBbBAmvOgH/diNekGE1Z/pKv3HluVEKjqPuRB3l/oi/SfznNvx/r4Q0mH/b/xjv8
	 ddzxCok2arxQWx+/PvYxCrj6A2Jj1+ummorlRT7X+gtRsfukskE49aY+HQ/hm1UUmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iN61+eEE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EXiRqzHq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268D0606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iN61+eEE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EXiRqzHq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796911053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=iN61+eEEM6z07Q/04FLu0lttMC7Uk5/mgKYNZ4zHMgcmfPDx1oareZonBvuKbUcLK5a+KY
	n3OnmIr96VqgdwISblZIzLX4IXW6Lo7gpyp9bzYdK6egvL9/I/N5DRVbamEAPVONqESmjN
	16hBRl/nSbWM6vcmBR4WVJ2DQS/usaA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-sSPFWvHrOYGE-4E-kJ1P-w-1; Thu, 10 Dec 2026 13:57:31 +0000
X-MC-Unique: sSPFWvHrOYGE-4E-kJ1P-w-1
X-Mimecast-MFC-AGG-ID: sSPFWvHrOYGE-4E-kJ1P-w_1796911050
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0af48c18so1466401f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796911050; x=1797515850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=EXiRqzHqVnOuvyQlNOXT5km51JcWnbNtnkNdUz2cy+HbncuPbSKmqT6ZWjqnDJqg4X
         aiRPZWWCLWDCe0WMtXDVA/tKBKYD9M0/HcJan4+P1mD9FEGxFw1eXMmLNwCC1b6Z+crU
         fKcJZXqCYbgHwPa0g5Myi9xeitRE3oKf+wWYLWrRSGjF45Lwp1f7h/CBLOhhw2T73UGO
         vepOo8Reu5/9fjskw7erdJMpwFl/b0wF2AQA93Y98crJnGiOiuF2dsMaIsA6T/O9yL1I
         3usX9ZdeXu5LOQmm7fWmixyVTBbjHMD/fYDLerkcgeP9axFM4wlgY/whsUPB5MSabNBY
         ETTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911050; x=1797515850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=pwFFX8jTj8eTizXT+VaP7EfxZdSBv2T7RfvTkBe+0qrYwOkHdqQhHC7nWuZFPGD9h5
         OKsgItP8x/dN82F/caZSy34X7P4qANMhp8RoPgR4VT4H3Vl8YgXLn/GYmeqITeHYotIJ
         Yv3QWh0GJftFOsSTSfQXi87/zF7EyblaPr0WoZJxqnSwDYR1V6F8H/K2hrhDnvkA97oT
         F6GkWOtypcWZ9Hbnp/uYFrww34AtkoYlJxE6mFfm03a1vpANXt3koBm5F2SlzGLEAa2R
         dpG5G5KNBGhoQkCypZ8rPKIL/0BVCJ0OC+8/rPfny9Ae1gLrG9Xqc5MWSU2EBBt/BD9j
         WGTQ==
X-Forwarded-Encrypted: i=1; AL+hErFcbszlduB8yS68xEa+uQBAQW5EdOxA7FluFWx/NC46PnNxCaWf8eb27ib8CXnsw+xp8ADynUcU6BLIihs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGloWlufz6zlYDw0/Z+LUeMOnZlOgjrJnmi/FsJiew52fPpCi+Q
	VeHkxugbtht4PKtQuEJAmyFUDoYwKFntYSPLB14YWJjr2VRDco61TRBg7bWc2OHgVP5s149XLhz
	wcgVR72mepKfnSTgNN2kvQTs4YoxghqEgj6q1r7Vt5zcczsMjPcqznZf9GjyFghpJmw==
X-Gm-Gg: AZFdTZeF1xjvPbhh+3q6G3kQjViduPqjYn/bAPtXPPSZKwssTs0D+gvUbfGyp8LhbgY
	UWHp3B+vHVb8dgxTp0eyaNaYBHNqryWeU2PfKr1vnjYLCMBMcuYII3cJgr9FkmsXIEsEayUOFas
	QIqQHwa/fKymFAyVzc+L00Hma1Xil/1Rrnx7iSdcxI5U8DT6kSrcM21vzWh2hSSN4z2SeH0bh83
	sIE1ctv5jyqDAvRog1msMtWi+fTjm3uwi299s3JYwxzIS5QhxuokujDfxQjeBxebYS851xI6T4P
	CpWrOcz5/zcotKeTgeGDzn5Lk+q7uDEWkce4BQ4ad2yODoK3Qb9FAMJ7rnyMH2dbdMZPwGPAVk9
	2Z+KNTxjvQPQ2lDbtC2ZQBhE1hxibp60+zV0OqWufxgAjPRDQPd0zNOUiaNqv0zFlVWtuxNmFgw
	1xpytR3zoEaPYL9gHCWTQ90Z4JDsspqAJsCdsyU6LiAKPzmXWxZS/5kYRwsLshls5Q4Kp53cOAm
	q5pEZmMeTlwVH5VUFkeWjlz8asSJgpWjBaxk0YrarpvVZ9dwDiQ2Uo=
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199935f8f.54.1796911050194;
        Thu, 10 Dec 2026 05:57:30 -0800 (PST)
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199907f8f.54.1796911049786;
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12917322f8f.48.2026.12.10.05.57.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Message-ID: <8bba5fc6-3f69-4a31-9cf5-b08ec9bdd35c@redhat.com>
Date: Thu, 10 Dec 2026 14:57:28 +0100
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
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature
 trim cells
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
