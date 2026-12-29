Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506171;
	b=W6kl1jH7RtQMrb+FbrdOqYluOdl5TXN1/YjQmgDsPo4Rt2kUkfFdY1SzN+g6wOZMI6Lk
	 peU4e0VYoewut0+pQ8JbQViLw8zNSHHqkhLBPJmDHnyGK2WVbWjxm9+8LKbDnfEZHwT9N
	 rpPpJAav2LlxQauyh15pe99TKQaqzycPnWh7ultK6Yaj7UBuHIvO9UvqgMsh0caD1u49g
	 agARseibkINRPCI9birZvg20lqKJuwos2gVFRmM5jJH47LmIPtJJHC0L+js/lr+AFxrb5
	 Q5PeHADkrjqAKQ8eXTkDFNKkj/hCnN0qBMQatvEDWsFka5Y8LitllTLOW15Xy3lshhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
	b=VM4GKmtnNiLKEpFUyYJz12RAXAN4y0eCUh/ahrAuYrmCH0NRsUqu/Hr3SVzmffd17mXT
	 hrUsLbhR/eu+zlsJM3vgybvn1+57VYmO65LmklWrkaJXj3VzlWRAJ+Ipzoy4s80mJMB0w
	 zkpLLN/x3qHQp9R+AN8WqmChzDHMp4PNEFhyZFJFTtgoxK+HWpuZltZqFwrL8FwNEMV0p
	 5vaQ4rH8649TdpIsiatIdXdxGUmbY6F34D0RyP4vooVmN59hnKq/w7DVMG41E8jIAGHR4
	 RkQ7wfgZRr47zZvgwelc9OCpa4I+7msMjQZhnOBrL7l6lNcQOMijws1AoBS3GaQx1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CDD606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DssjEnv8
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c599178442fso850819566b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506169; x=1799110969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=DssjEnv8RSzZZPATOVOgiaHNV1kx9w5FsP9O8ODkPsFvzlyDW1UknszTvqi94XT+K9
         nrG599veBWNvNcpBCIAXGRdAyOtMkidZZ4xnqNz4PPxPTsxq5gzV83zEBjE1fLb72wZ0
         nCxYwjf14GiGFWgawC6E5US/4y/LejEQuJrPHf6m/u0iyU8CPrO++hc7e8aqyZYQIhnt
         K/EMIFEIlVgGW6TojNXMTi4RPDk3bHnJwcVGNQlxp3aodTqIjx361Q9wyr+KWhQ+xclq
         WUr6on4zdJ2k3qHka6IMREoGa+sBsfwaZHUp73VAzMRfSpIJjoncgKgetjYspKqmS+nA
         NWiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506169; x=1799110969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbxDktjN4WnPYOLe/FTvp+Tb3h+adXScPU+f433blYc=;
        b=mhG6oRyKMEuJJCpAy3SyEQCGOB6FpFLgxpDgtMRAvcqq0ICRvdxQShiSgy8bz2f8TF
         JvnOfCh6BVNhbec1qK4XAdBUA/0dqCax9MLdhDg880ESwj29f3Epf8yVgsSe4pjT1sxK
         aUQpmLmA/WlLGVEXgX1z35H7WfoROR103gzJiT75QMiP/aGdiLGian0QHKaS2kka4Mm1
         6t7CWgLg97VrOcf241uC5EWlLLQ5SUcYmYo+3BgRIz1TlexJbsrkfpsC9wSG4J8+WPzA
         sGavKT0XmUzv90FLwlAtdIlK6wW0lspagySKqUNH05taUD1cRG3Ap24bdR7C6Q/Zvevx
         u7aQ==
X-Forwarded-Encrypted: i=1; AL+hErGf/F7acYyr2lQpEVv2dn9dn7+4X/r72PSmcVetGT0fRpXZKNQS1ysbu0p6P1xjWEsC/3pWuVpHA9enkMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSAbuUDa9eW+Wet0mjVvqjti5UoYDYUCdXCk5QFMon6uSM131O
	+vBaDraGd/GvjfCcBcNcdjW2r0hV237O8F80y2n0B6VMrBLDKT756lyvUbIO7kwcDBI=
X-Gm-Gg: AZFdTZeBGZcllFaNGOgHI9JLs6t+Puh5G5s2iAlffx76WrZVYVnkYqvadS/ibHv5leA
	Vkh1ic1tzo5ucWPTQwaUs7Kb1rAj+FNhDeMpKxAFJ3PnXr9N6wubuNMpgYlKhI5QqrB14B9v1Zt
	o3zxkZensV+Ydcr/25c1ngvU+6z8pR6dwun3/PX5hxeV4afkk8lk2uzCt5dDb4TB7Db+sBi1JI+
	mD8UORdDa/eHksbV673rD0tQIakhurrnZK4d+GCnXuylRQI8Eg6M467FxKiRAcfAM+7AWngqZXS
	08SVI1p5FNdRedVhYwkZkLeXLhtVJNX/FAoPV0VQEtnlwLOlIJrH5ST5vO+J+FVv8NInnH2p6Ap
	X+4hsz6qBxykze5R2+7s3AaBf4hURFjUt0uD8PPJIAgz8JiyVTF/yDIeMdMcGc4Hd27IYWsnx5X
	2+YyIeZz+VaTwlj0h/ajCGSFU8pTPB5mpuRkDE0FrZff7Mi8iDs87Q1uBUxtKr1wuC0z5nOWJfT
	+M1f7rPCgYB5wWrnMf4oZ8/DJb6AnyTjG123KWNe8TdfTBNsjiThJBApE0+RtkXe4qZoZLMj+MZ
	B11G6ngqky+jGfNSUTn9GGCZ7inqiReGM/gZ5mS6ObgjgaznN00V7hivPp0AfUtCt/Bjix1dzRg
	QbYQVWVqQZgIyNzrExCFqr8fVcINWFtA5/nF8X6bmGkiWFXIf2T53UL6VfN64NgZN5bJ7ILQkTa
	Y+mexa
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1225905166b.33.1798506168957;
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm20940211b3a.19.2026.12.28.17.02.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:02:48 -0800 (PST)
Message-ID: <dfcc3718-8fa0-4c48-9817-6776417f3618@clyso.com>
Date: Tue, 29 Dec 2026 02:02:44 +0100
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
Subject: Re: [PATCH v2 2/2] ceph: preserve writeback error on cap flush error
 in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225033034.350385-1-dlzhangak@isoftstone.com>
 <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798169440.6B2DE35B.001.4jwWTW02n9z22Vg@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for your patch.

On Fri, 25 Dec 2026 11:30:34 +0800, Daolong Zhang wrote:
 > -	if (err < 0)
 > +	if (err < 0 && !ret)
 >  		ret = err;

This is still needed on top of Andrew Morton's 0d669be7d23a ("ceph:
preserve data writeback errors in fsync()").  With the data pool over
its quota and a signal interrupting the wait for the cap flush, fsync()
returns:

                     without this patch             with this patch
   SA_RESTART        0                              -ENOSPC
   no SA_RESTART     -EINTR, then 0 when retried    -ENOSPC

Without a writeback error the results are the same as before.

Applied to the testing branch as is, no need to resend.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
