Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920510;
	b=4wFvhKy8u1p/oGsGxXN4InjmGwvkJtzxOOFfpj14OV0O8qu2ayb6OSf0xM0zzxI85O8N
	 Urt13EbzrbK69xDMkii5kWnmRJm6r7FE5GYqpwt0YnHUA3xhKu7YyFZUd+Byj9KeHuCSs
	 JtkXkMuGo0nUQAF7irncCQYMvUDTbJhJmqNYjhl147D6obylcQECY75vjOOxnpHbVNSyV
	 d1Nfv9/OI4ne299tvQ/L1uft9mbq4ZipH1SwbvvLcO3yHylKFfIsoO/CoPc+/fNRF4lqF
	 yeAhQHJ3GshizZE/IWcuSWnOGwxM06a4I9gxRrSt36J7N/V4s2dGahadTNZVaAQbBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
	b=GC6XTezae1A+gRhehwtYjhSCV7LmbgPWn7dfv3NT2hk7Z8g69Bnn018N3SNbNv3P85MH
	 qvGOfvd0Dsfr/WQnwEzrIaqhCV7EtMxnWiZ1MvcjU2dxSF1Cr7ZQyieusJ8LrHiSNdeZH
	 zffDNvxv/XA2EEwevCpZHHNp0PMc8gt43tmo2Jb+TT+xtbpDhg65jXBOMFHh2mjlsYIjq
	 c28uYLJ7kvUAf57+oVUzUdri+2aQqovRGt/pa/QJKwoH46sarSL0wPK2DFcbTWZYlVDg9
	 vapx+xFAwxzy2dampjgqIz+Scgumq/K0VA6GRJxt/TsjF9HQqTagw3eoFej6LXMGIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A4A606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A4A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so3563301eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920509; x=1797525309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=sBJjbYK6cwiYusid251aWpdyzccSQPXUG6EgTtkZ3wNcsMQhnvuZIQxw+X6p/UVO1N
         IvZFf1ek6LWkuXvf0yV5bbyCh2FiFdfk+U1K0kym7FeEqa+joyvgrmSBtJXmom/86BNz
         HGzkydkvkHi8BMTXC6QXjrC6+Sw8xUg8AAHZU977NUmtEfj3yrs1H/EqdUaLTEWdqBmo
         W1dX8fG3Ab7fqMaIQv7Pog1wwfQ3s47FtaCtXilYYYquchEUtU9B7n3PxlbFIgy9FLLB
         JZaqQnjAY3gdwgEhPaQx0pCFyxxZOFdVluyten0xY9IzWpS3OkkMsRco5MBMkhy7lS4+
         T5bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920509; x=1797525309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=DzDq0Mfc/ZdiO+/7G6LSAcCKx/7PpqMI+wooagoqC8LyI+InmrMIhhBgbdp9p+RsCw
         UWZuZRhqVK39z/TGKSR7uiYGTf9t2GFNcztXkm2TisvlSHavebXMZOdzmfIuHW1jUG0v
         JwM3hKbUf+uPEyPjIDFruJDrS3ERQG2yJ6EfPeZ0HbzWaBfK4g/qEnkCG7tnoJ3t0KIQ
         zEkBFOelB7gGSnCQyMr+sGVp8ZLqXmjQbMqmZQqny4hmz+05n7B7UQw0nZiaol1PkrXz
         aZZy0A9CK5/wDDxPe4NmQrTkWxz7xsp9enc0u5OqJPxTFtJekhLlP2mQauBLtcjrLbL5
         vZ9w==
X-Forwarded-Encrypted: i=1; AL+hErHNylI2hD7KT6bcffRwwOe1v9H7wdNlITm3egPzv6hc1G5fvBF/XtlLxhIgEMsN7vW4wQM1C0WQPjf6R2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCZqaY0ObxFR+wE+Mbd+t9/ESdNOzCT7+Yj0300BFUVNGrTG0S
	ag4t03OCGc6dxB/Mw7PE1i+bmyV1Fab2WArQpf0yq44uJufx7tgqu8kp
X-Gm-Gg: AZFdTZfvR33tGDVIxMMUo08jmaOh+jXb5o3XzEEMuBe11XrJ0ZxZN31FoyiXXjCGbWb
	+3FP0lLQoTNU9E5EbLMs6cRcAhoxAH3PUX9T7DwnBY3HMrYQpgiRl0KnIvzJTL34/c2YwwUTmZp
	QgIhuX9F/rAjMh0J6MUV07NLMkjtjc2k4SkCLe4B7LaPwRfCraUcx5h1qNy6TFYhrWHf0G8+qva
	qh2yn5gWQYtzMf4bJMuRmMp26RKDmgjHbpmusQB4nRNfVsn3+sciTNt0ToQmqIB44xGUfCe19NC
	bgpMpnkeIog9J+o4+UBLCniLgvs2JX7vSTdNKnpR460CNqxzbD2voExcCUxzA75FGgncUmQxcXy
	nV0ReuJvfq6bdUKsX+vxvlge8CsgQdeJDVRdDCz87ovBMIpQqrjfEatvX8fS32mRv2Pkt0aDguy
	DCS+1HzsDX16k9sMxKwEh6uuQ1agwvproENSJvpCQUCjLoWvRTdMiVKaFsmsp1O5H416fQg+b8T
	Tddemcg/1U9Bc2nlKRx34khFxmsPwrgFe+/MEGLy5yhkbwaCKtPUrT74TzTEI1wcl7nU7vg9nSZ
	Qo4VUEF7Tq0y5MH5RWUBAfBWoIt3AWIk0SXrgjIgibp54ouyrM69IVEM3nYrz1GYG1H1GYZ04BQ
	=
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr6375682eec.8.1796920508852;
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 16:34:48 +0000
Message-ID: <20261210163450.1573095-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-8-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.

Tested on an RK3588 laptop whose charger is described as "ti,bq25703a"
(an SC8886, per its vendor device tree), on 7.4-rc6 with this series
and CONFIG_CHARGER_BQ257XX=m: the charger module loads by itself
through the platform:bq257xx-charger modalias, with nothing in
modules-load.d, and reports what it did before
(constant_charge_voltage_max 8688000, constant_charge_current_max
2496000, input_current_limit 3000000, charging). We had carried a
MODULE_ALIAS() patch for the same thing, as the module didn't load
without it; it is reverted for this test.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

8/8 isn't covered: CONFIG_REGULATOR_BQ257XX is not set in this config.

Thanks,
Weihong
