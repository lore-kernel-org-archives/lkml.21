Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184216;
	b=AqATFTqkTkkNWh9OPcWV20zub9rx7GDJd5Rar9DzG528uMf224514FP83xxUnHsPfQC1
	 izo2+yWI/JRWG4+GIGLgya48ylWyqMP99eswtgU9TW5sHkt7dazBCI4NLyqyhiF8IOHPt
	 I4YRK6TvqSCG08MvlM6hulNc0I4GJ/7EUVCeDK7wpvA69bKz9XXMvoGpwGxjqCeZxJAWb
	 mWl4rwrcaewKpXhHaU8SE3ST63iy/QPXKchoOZzgz12HEuXT8WCOM9cgss3I4RVpZAame
	 y8k4uPOoWZctlEoplGL8ehdsPJiNKITwqGWWsOyp3ViisIj7/6YUXVuYzP2F9L6IqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184216;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=DKTmH4LlTlY9HzoQaqzXypAKBRLbCGilaqkCKNz0OZm6foLeiij0KZHxRp0JpAFsfDM9
	 yS9d7+HTUmsko1p2o0ZoyyAmsRc73baOikdRo9V+OwdolN+B9rBuNTTNBByiQKNIPLhub
	 25sW+0C0BBr++ZwJ0WRGvWqBNpA7XQvh4VlVZnezFIpBwsnkIkHDQE8Z14J09jCs3YJUm
	 iBI1xR1Rvh91Z78r07uuvvvUmre7MR9canG7Vm7NEybF+uGAI5RYQSxX4Dn+p/td2t6eV
	 L7i7GBEXlHD3FEaamk2GlGB/pasELdchZ3ptv+Irwd7okvfC/XbeaUT6HBXCQdAkZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XvPjZo/l";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59422606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59422606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvPjZo/l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=XvPjZo/lllWMe27VU177tjej3YpOFA2CCDBO32kNiD2QxRVOP9ayTAT/S/ZHDfPscXGqKQ
	BPcjMY727qqdwjjvghEqoswtzfWt1+2TwVrvb9YkCrIkHgpCzQ6lOXx7C4wNhBpSZO87Eb
	O1hRN7Tf3DojvmaJHtmEkvuscMvrBo8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-401-1VYyIWlxOgCSjGZjNvZgrQ-1; Sun, 13 Dec 2026 17:50:13 +0000
X-MC-Unique: 1VYyIWlxOgCSjGZjNvZgrQ-1
X-Mimecast-MFC-AGG-ID: 1VYyIWlxOgCSjGZjNvZgrQ_1797184212
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so20594855e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184212; x=1797789012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=cev4j+4Nsw7xbGLShJ5Ne8NcH8ScaJn7y4AiwofNW2/ffproZAwn6LtEthD17HI6+h
         IWRf1rtjqTtXFc3Lud18Ic4XAtMlCquexrEKHgA1o8SY2wFQ70cJLlFTd/DQJOaZFwxu
         NLPMjgm5yTh6B27W6cZg2FJ1B/T1258a04h6bWBvszom0U+qmf/AEUlQNkLc8ym253Un
         bjtFFjGVdV10zPOcFh43Gm0Y80JQjzcRyfAoywDcIuU14eOZlEHGf4Vqz4dqAmt9p0Cj
         lAJs08oZOAy8mkFkb/8zOf1/vXEjQb3ta+ZlooZ+wX+E0laP7zPVO/TT8hOQ+VB0wp4s
         l7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184212; x=1797789012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=TV6F0CuGnp3n15xn3gduDboVktC1NgkYyiy8oysb46MiGMt2AYZfH6JZXpFgOFIEtI
         HeEUoF3oQct75lOkyA5D138QWG0c9urYJ5qWt9Edn3U1ztOig+UiqurOrIGvoLqoRpuQ
         vUKSJgbKJdF2HulooWnnU2SnQGDDLIx3kEXpcOqvWqJh0UlSPYnkBfxn1eQJEj9MRume
         c+4nSvWLO/5d45fBp/M0tri+GDengS4GseIhkrwySe/N0BthdhyMjoKBLdhYBFcjE8EE
         UHGNalUTxUnPjFiEcfYmVYzGTFi2Mou6PGdrDzVSCC0VyghQywSypUnkA7ucji4PRT0J
         XJiQ==
X-Forwarded-Encrypted: i=1; AL+hErHGGqab0zFUV7971oBlAXQpYHqlW1DQF90kJFUI2lSccr+1UoeitNfbo7Cef9FlswZOYXc77CKgnyiAFH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P2nCJuKt8hWtMfRUx+xpDA8or/SmyieHxr+WsIQu1znCi4jvd
	L+q75rJpHCLmCzzYEV1IPKiuLpV7bjiHkQDtsQCAvGoZ30vhzUUF+OaHIRCBJJTB4WsnhMxOaYX
	HNL073a9gZczMtlOZfvKbxEyFdEf5tqk8kT9WH594S6Je8dD7k073XqeqzuVWYFmrxQ==
X-Gm-Gg: AZFdTZemOrhO+jsB1Owb7aFhwaNAmsMSW7g/m6qzuUYnYz0invkUFN281SbRulDdVQk
	wOycoLzRjF3/rul1CBkiBFNcDe+1GBbZLOoGHJHt+S4zs+boj22rRAALJO0VGP2Jrgkqkkvf5gA
	p66bV+D//3d82QOzNqwVI0KsXwBuiUm5F5s7y9D0/U0VKMhdtDrdZL9jpWLF7fsFXmtTiLFgcA8
	r87EIez1l9n6FBo7CHUlIvPOG/bUSVeVi+eEXQU2E/uqJsjx6dH8Z25dJ9RG/AvcNCge8mYJZNr
	4271tMaOVLSpcxn7rOzCnIojOiTdB9JKyoQvUGHF9wcmUiE0LyEIjKSsEwKEcg+r38q55zu0fHf
	9QHWFEXFp+J7lvHS5yxIGhKqJu/KC72AQ3o9TTuatu7tLQVdKORt/BgUyOn5Ptg/nXcPyeUcplA
	pl4ZtD0DBeWXUN8yPAOFERkCpsBX247rUkALj5FU+3Ai4rB9jKLE7gtx8oMhrXJTSlhcjLsWV9U
	6O0rwo4FZOSPovZ6BwF/O+/wWh/13H9wMcwx61zJ0sf6/uZazwTgFQo
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67644215e9.11.1797184212303;
        Sun, 13 Dec 2026 09:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643765e9.11.1797184211948;
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm209612775e9.9.2026.12.13.09.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Message-ID: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
Date: Sun, 13 Dec 2026 18:50:08 +0100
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
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org,
 alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu,
 srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev,
 krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org,
 palmer@dabbelt.com, troy.mitchell@linux.spacemit.com,
 p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - "#thermal-sensor-cells"

There is a bit of a mismatch across the series regarding interrupt
handling: the binding marks "interrupts" as required and the dtsi wires
up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
text explicitly notes that threshold interrupts are not supported.

Could you clarify the intended approach here? If hardware threshold
interrupts are only planned for the future (or not going to be used),
"interrupts" should probably be dropped from the required list or left
as an optional property if the hardware line is genuinely present and
you want to describe the hardware completely in the DT.

-- 
Best regards,
Iker Pedrosa
