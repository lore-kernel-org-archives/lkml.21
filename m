Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932156;
	b=xKyJ+ufpO4tFOTcAzFgE+4reaykh4ClXYC+xrGyajV84sNNAsoSZ2/PfGVTHfHAKk5cB
	 gy/GDQ4SqRtoQ46SZo5Xip/XGCBQtrolRFdeblg0JAyRemMRwEhU1VvnRnHb+caTJCuCy
	 uD03m8l7h9Pzc1ZEALRjS/d/7+fR3DgZlC2ALbRNlG/YnjlgudPQXsBge4f8xnoW5sKbG
	 +Ja1oCeGzbDMGfa38YDWCwbY341cz16BXarbGYVlgm+/UnQ/nyYDEsrjpLXECuMIgGBZo
	 7m2f+hcTGhUttESSu/3R7yUBCL7caoSVitMc7cgR0e1M7wZ3cee7cDsx9SA69yEK1Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932156;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
	b=UvI3ViPVqjgdHu/2Mn6me50d9LHZj2kktam/Oo3/RO2qxjcxPSTxm52ZBP35fFt9s2Wq
	 oQIjlsBvpPl9eZl/qxAQVFrd5HyNd4aNnblILnlWt9X+kc8RtFkb54THWFKO1+qi2fvj0
	 3+zIAz8/VlLwzxwMYnQuM6SSAJvG1FFPFkcCQfDFW7zAS9DKqhy460TppoxUnXsDi0xCL
	 Zw9iYJ5tbqdzFbLF48oD3v6CqBlF6c5/9L+TFjuZayGDfQNfyuJu7M+KrkMLvmgtlsS6h
	 ZLAnsnGhf57rnjv1ukNLuwN4PwcW2UcbAGYOznRb04i+n7RrZtLm6f/pmJFufm39vEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KoLiBK7A;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA49606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KoLiBK7A
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-680b9ae988fso668715d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:35:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932155; x=1798536955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=bSftcp9YP/nniro+ufmKjJsjJj9ZfuTxnEtRZg27ewZ/+mw2fhe4nQNIJaEBQCi3i8
         H10zWsaVtqwUTq5fsZ1JgbRmgghhKMY7Nnh73BZobWCNcVcwaroEkKwRjYb3PVii1+a5
         z1Q+Z/8UpJvb3bWOJ8vR3UR/sVIHrjVbzb5X1Bz4iZzt6OQtQatCr4fV3mFrQcQnPbHl
         3zo+eIsXfQScFwc6LG/evot/YqYuROkAlBSD8MEucsOxeRp1iOdxmbnKMq2oQQjDutbI
         n31SBucQrKs5GqOq0o15OW12EOreWVUpQHvKDq+0q05Ui5Q6WvWO/XsL6lmRxCs9pgO9
         ikKA==
X-Forwarded-Encrypted: i=1; AL+hErFa5yljzli1c9EtMK+9GYNzwhyeImIK/owWrdF3aTSiSYmJsAWc7oMRl3gJTn1VZMLNdvzYyu96Xw0An90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmmTxSUxVw120L0fI/y3/o6goOD262h/8U4c/SUt3RpLev+XB/
	w7rrwHXuxIkP2YpOvVg12mXF4CH8ctmbViDc2UsFEmJYcqp8zfC9oedZ9XVbB6cqQxXWChMaQSD
	1CgcpMnffACCRzJuMi1r9Fv76jHRM+01MH4gEpdX1jY8z+59q+/iuomg+FYPoNE8AfP4APb/KQR
	9HPIE7kacNGTIl2xNXZCJkhtL+hnsUym16J/JADjH0viunT0MQ/1r3mIXMR2g+fUrXq0LcDEu+i
	OBfojr0PLxO6VRWt2j0WyN+kg==
X-Gm-Gg: AZFdTZfeHThuMb9ACuxguzdYTO8yIHvFHze5RXQgU3UiEfYNDN8pbjp741Va9ClB3el
	89nEh/LhEwZBN/QXcGkl9hwDiFnshKRwwWXN/it7e/kv30AdZSUq0CubJbbC7C3tRFuJlChssXZ
	M2uY15gvoNBos6kS7dEz6qnIBF0aK+O5YevwzbGKHobuHutr0I6agTeJJAAaAcAWv5ml0bCCkZP
	QrxUvDjI7xHq/3THc5ex7bJM+9vp5cz50LV6rvesw8cd/rcHCqdlrMuyAnJ+7DNPloMB5PuSyb2
	0kP76WikwW0ZT4Sgh3hz5R15vaTYblttRfmJzixJGAZLk7I71yln+rzAUvUt3h8gHJR8J2Di8/x
	9YVTGAks+mdXXJv+ypBc/sb4bzd7oKPsNEru22iKczDxJrvdtGyV0Aab3eElDFc7kJZcds0kW7y
	WRL1dbkJy7lTAcUOVS6Tl1HjsDtO1RZHhY2+kHVtIPVjQcEuaqJTV4
X-Received: by 2002:a05:690e:1348:b0:680:4d9f:a214 with SMTP id 956f58d0204a3-6820e9a1275mr454113d50.10.1797932154953;
        Tue, 22 Dec 2026 01:35:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681e3678177sm301081d50.21.2026.12.22.01.35.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560811986c2so7683611cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797932153; x=1798536953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=KoLiBK7ArChE2NeXd9lA2Gna+Y4ix27n2A2y43YcV06pAlS5Ib/3/Sh+h5xit8G1jb
         pdp0toa0+r0yUg2KWvmJ21UxOOuVSZzczBIpMhQ+GrUPxahmmieWb6RbRGHqj5zp7ho4
         PQ9c0ONtXuEHPn2+WtnZ+bYsrq5Ns1xTWt8LU=
X-Forwarded-Encrypted: i=1; AL+hErHe5rsKGstAw94HfPzNSg2QSmJLheylD16QlwTk5ZGCbNc/eaQ7xph6/zqGjmRD6tyNbWpM1pXmjvPvMic=@vger.kernel.org
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171801cf.7.1797932153482;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171461cf.7.1797932153107;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
Received: from [10.176.2.139] ([192.19.176.250])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm70747041cf.22.2026.12.22.01.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:51 -0800 (PST)
Message-ID: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
Date: Tue, 22 Dec 2026 10:35:48 +0100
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
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on
 Apple T2 Macs
To: =?UTF-8?Q?Ignacio_Gallegos_S=C3=A1nchez?= <igallaecus@gmail.com>,
 Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org,
 Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Aditya Garg <aditya.garg@linux.dev>,
 Dawid Wrobel <me@dawidwrobel.com>
References: <20261208122902.176043-1-dev@deq.rocks>
 <20261221171725.165203-1-igallaecus@gmail.com>
Content-Language: en-US
From: Arend van Spriel <arend.vanspriel@broadcom.com>
In-Reply-To: <20261221171725.165203-1-igallaecus@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 21/12/2026 18:17, Ignacio Gallegos Sánchez wrote:
> 1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
>     Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
>     the same as "AWDL sync: Invalid exchange" and tries again until it
>     is accepted. The transfers completed regardless, with a third Apple
>     device nearby as the AWDL master as well. Is the rejection expected?
>     If it is, could the message be a debug print, or rate limited?

Any iovar sent to the dongle which returns an error will show -52 error 
message. If you built with CONFIG_BRCMDBG you can set debug module 
parameter to 0x1000. It will show the BCME error value received from the 
dongle. That may give a clue what is going on. If retrying works it 
likely is some busy indication.

Regards,
Arend
