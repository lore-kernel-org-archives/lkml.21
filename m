Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184553;
	b=PcFxAsUlypknQaNUFDTUaIJEHKcxFJUbJ5bImXbLsA6iLNR81J7h2DrgR0xL/JkJllz/
	 fG0wXWNTD8qofoA2jdatGiRDNhOk0ugMGC6MxL4udx8sujS0gVreCejU+zyddBJYmXziy
	 ykMUw+BjxKQ7ou8FadyU6M/fGf73u/cgK+vmkuzQamEJAhKpniZyrKsdhcwQEtND0yQPT
	 44iYju4LP3ouC9arolhVCy3OoLWlJ+S+JGp1Qur4N3H5fgNeJI/qfvw26B/0lta0zxvTN
	 3DUXmJCLhblb27qhUL61B+S8HFVofE44/TfcnzsgJXvYSJjvwRxFj02yo9c8huceaRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184553;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=30EohHywcb/PYvGw0aLiXRo9LtChrStqIcKG4jad1LZ/UqwfUmvSJRAeVMRd+n17BcWq
	 J1GeGVLaAtbc46YAw1McFUgLVCLD5wSOTQQpTDbiJeOHkGW9xnpJ4SwS5N8bOjLlh2P84
	 eIWAdhkxmiUWeQQ5HE2aTDRsY7WMRo21SE1JZcmq/FKzILpKTBRQGonZrKq4wz28WVX7y
	 +VfSmjAQ+vWe9JCQW3cLzMJJOyeKFa3W8WI/kzpmoGd0IZS8KgCMvOiEaHzJaEqGQl2kB
	 hLvalZvEqMWkwV9OJyefJWoZ30XZV5RkWWrZScXrBCgXdSOFQZHERST8BvLecncIypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DA5606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DA5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=fWMGK80P6A/43vDAU3tT1VsN4D6ggoY8djAHOGyWXMjGjlQhDu3AfpIAdw12e229foPboy
	RY6TMHm5Fkf9VrroBVw25Yck+lRxpCntufxK9HWK69NpZzt0OMmjymHapMhcrziy/41t2e
	HYUWYvgWnOm3EiKV3V1UlnNqYXhI1WY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-303-HZ1Q2_hUNkm9-5AwSQCG_Q-1; Sun, 13 Dec 2026 17:55:49 +0000
X-MC-Unique: HZ1Q2_hUNkm9-5AwSQCG_Q-1
X-Mimecast-MFC-AGG-ID: HZ1Q2_hUNkm9-5AwSQCG_Q_1797184548
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso4592445e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184548; x=1797789348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=OtU4AQXCbVN/x74DwgGKPITIAnEa79ghJo9526oqzYcOUZYL1Y6kTM70wZJBeL4gBB
         n0rSY+Dtev1MT/zRvFv4KpjbVyENTtyutPBOzK61eDWZw6thoivWAjAonc2VRRQS756x
         /CmUIAZVSwvFYAhZQ7hXRl2Av7xC4Fgz1NvTjFzVkBrrBRPYazwIpEs1L5a/WhtAPq1w
         bvSnb7gkkOvalsBxce4m4JeJOgl5FyKsFPuuTvenqiXFm4zp4zYHbnCiGAq+jBdpe+i/
         hU8O02OrceOPW46CzuDyl5mghQu9jqBuFKzMHBCCCRz8+ebGtf0H1w8H3aB2OQXA0oAf
         l9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184548; x=1797789348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=j1FXJo6gmYt/6JtLYzqhUBnjuxKrD9hB1PIV9hgvxsvtB+fJJ0k+CQ3Eg96ywF4jYL
         ex5N6g+mcuqt2Y3OWRDOfBtZVExkHddUYERcBlwj3iyOwq8NUkk9e7B9/j/wJvj3yYu/
         eaJrgTpTx7wCkOoGivWamSPT9Mr+YjZH5CGZlWjO2/Dn8hWzqo9INJEou4jqWluZ3ecv
         J5n5i247Rl2ACDSR+XG+JbxcGsqFkG/pTdYaBiOMZdT1T8JexCKZ321qrwtjEurhQItb
         nfkWGmi4mx+NHqi0YqnY378GkCVKJ837tLiyhmYMxJqJmPDFxiiQPAql6A6pJQtBRrDl
         wO6Q==
X-Forwarded-Encrypted: i=1; AL+hErFaO8zGVHFU+luI9il7RR0zgIfG4IKnNzYV8Fc4WoEs7jikJYnBG6unnaEr/n5y1ytneMOHxzraLEqfFOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Etw7VNvXuJLC5qsqvtYgT/AM2nvxXoVsxa6ZI5WG0Uza/33Tj
	kMFmArSLYS8hBTbIWNaPWRKomi3eJ6txwL4ge9sCdOAR/01RpSxgcpQcJYsbygwQZLlmxVFGQgL
	tIg+cyYjXrh57J4oYJ5/MhYjLZA3/HHKuRbnX9v/AHKUN1spluMW8BESpYbcVNxAtww==
X-Gm-Gg: AZFdTZddB/3r/YX9RXnIC5AN+SGA2YzyZ3GLcmIZUcYQcXehDFUPHDbRsqpueWIY5F+
	geXB4tq80arsoH3jqp+hAJ+ctLeQ0K2URcYJU98I/0aRpGdhkUKd41ZQemfgciTjv0sAnRhQ8Lg
	hqGLOPnpu+5Q+AtYd6glgqJDZ6tYrStmFZ6nYHSh7ApvL4OT0zQQ+zBzDnFJBsGSq0bgTH7Tg+T
	LzUwjRc9CeO+rw0hKBIeKToF0TjLZTxTk9dRsvq7waAh+yDlhTx3RQbVrXDQ+/KmgGoEBFwIuV+
	/jwR5Av4SzZum1OeWVuoqMUJum6lmmodLLga/NAka0Vm2A1zamVgnIIvfrGC0t49M4b12ZZYhOj
	ARQdOjT18C9ITgNBOrwx6oIuNnN0ZZ41N6k6Fa35854SXvfuw9ChjhdxU8zQrP3sYywNtQ77nbi
	6gm/mUmsfia3GavFn673ZTCN/UvZinL/0rv5o8VzqW2tr0CIOE30d9DQ77GI0bHbVHe3EqVTLj/
	/ZQvztj19ICgG/pfw0IJk++fmnyVouYXhH6lGCKWOoDJpyzhNS9CUU=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978405e9.35.1797184548314;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978255e9.35.1797184548035;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm214723255e9.1.2026.12.13.09.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:55:47 -0800 (PST)
Message-ID: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
Date: Sun, 13 Dec 2026 18:55:45 +0100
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
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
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
 <20261204142313.137015-3-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-3-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> +{
> +	u32 val;
> +
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);

Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
glance, as it reads like enabling all 32 interrupt sources rather than
masking them.

Could you clarify the intended behaviour of this register, or perhaps
add a brief comment explaining its polarity? If the hardware behaviour
is not fully confirmed yet, it might also be worth checking alongside
CFG bits 25/26 with SpacemiT.

-- 
Best regards,
Iker Pedrosa
