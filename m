Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028933;
	b=jjhMybUqw4kQH2/QoBwVarRvwT1mZFQ0cNK4My6iZVzve9sclOU5/+zeErDirXv2d779
	 1IhU3fU58H3+I5vsrtckKUodZDk4Uz2rUp4GRfCVQPWM72aYC8ZMS7b8BgFwUXCyBFsrx
	 O3rHXSDjmVQoG/0Uz+HXE4CIU+HHvZVfazd0RELTcZcJhHonXMO6+y2Lb4+tjmbj9v21+
	 Cvnsv2W9JaknoDMkk0U5i2CI0w4WyW7MDmfB+Ws2tFdLZhn98bfhRhcB8nhQzhWzQ1S17
	 DLNLZ062AilzbP1esTa+cuXbg3640i1f0iNrE2lDZHmeQyq4/2DuYr4Y8CfXdmGa1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
	b=j+2stCKmD9j2V7WEyaqwBAD1H2zu2/PSyLcLzNqD2KAuUZNHDHOGF85euPiXLCZBc7Tn
	 rUGOza7V5ubmHwJybJtKA1JfYXOoE2lq29QfqT/vTxNsBqIaz9kRRmb0gcP5Jj8rxODyG
	 Uw67nc2cVoooONBG/ocTMWhf9qlUNppt99+G/PHEcg1hdgGRZP7yY8/Q083yHaZL588pz
	 6QFgjmEok6qLQN9NzswxIW29gpTim82gYzGxy+rWPcXcvr/xBH/HG04QV/qD3SsUuaw9p
	 /bMtlshaYOO/TakcYJLuoI8+Bqac/1zu/Q5ecVrF/TH+oqzYdNfXFUXPdLBNAe2rXvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545E1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Qp4jE7Ge
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso14922815e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028931; x=1798633731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=Qp4jE7GeAmy25hbiaJKgkhz6cw0BfNqJKt14juai4jrASvc50kI4AYDxSra1gANPDP
         oG7fX89LzWM4gtH+fq934E4WWq6hpdkwCBaIIc4jJoYFKxw6eIjPhlxfZFgJB8cmGiiO
         c4j0B4cVVmJDKiP4lrZITsJJwbk5oFVzC6OcMSXMdLf5Oh9I9wzxFvZWPQ4LzcYCyuF0
         ZXHGls6VtdLbDArlK2l5N0/RbRsasWDc3LVtuROyaTHSsvbqIc6Q6/cGw/UdDifxS49Y
         7IS7pd0JbZOv5afrnLZjU2JYxEYvowQXndiApYi/72IV24VpJits0HnXn47q1batmYId
         a0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028931; x=1798633731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AnaSl1GOzD85DFu70bmPym1ObuB6XuZesT+TjPjGuaA=;
        b=k26JfU4HaIjvQW1skzDiT39rmJ1d1dPX+oj+aeVbE+APvNlEBFgVZzEr2cWVJjScT+
         JW2Xe6/zBNeyebDHdUMsXxHeN8EZ0DGMaT6fLoHn4GpodOyCPg5zb59N8bHewcRniQQj
         IBUeVT9AwXyJ1okuzJzX0qi4WF0m2bczXlMmY+yWvcD70RF4mZsnSne+lvO5h9CQOePY
         vlBCt3gipsxMxkTr6owM7AqO6otxRQeYciQuvsVXsURV5e08rtgwgNAgKM0+yBBmxBqz
         bdIcJXQnGfQ9aFrIEV/NAeKdYJf3m41K9txWZ2KaaeMcdRgEVvgQm24Y5f12HOL/Aq9d
         ooiQ==
X-Forwarded-Encrypted: i=1; AL+hErEOY3xzJ1wz6BljbueCWEiKxJBOpq0s7PAkqZhBH6hZFKMJdKdQrQYKLEb9fCpq2nLyzfJszrtdvzT/DpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeA9i/C1BC1OWTvYhVo778sVoMPtuJVcfs4pSZ9uINR1y+VImi
	fZsD0k+RTJ0GlyaHQpSfDwFmmWZsPEMrIHoaodnAEVacfYfUVBqBApxHaU715g9RfKo=
X-Gm-Gg: AZFdTZfCSKyLnHRRQjexf+LBQeRlhqJ0lBQqttfv2HMizZ7AQnjeeczB/porHRU4fHr
	ed+MNA27fcnfoyZbukMZ7qTSeXl2IcK5DAUaGvjTndwRdEY0QH6aHmclOBVlOsB+FexMV6CwecE
	/T7EUU/M4Rscxf5Y7drDyJhMV3g1nYVP6oJnj2vzSt9PHTZ51Ugurow1ZY3F2tpXkTR1QvcNx85
	jIEnK9gr2VfCAkclY/A1R0wHrk/9/CdN6rV4D9l45oS2EapGfAJgk9mQo2z4RIecsf1HUhdupA2
	PbwCemT5Os5GAeEbW7sHUTWl0Qc0nmzUbp9R+3rBCQQeJ76L/WGo5XsmnXd/59ESMp/57mds59V
	kSXBQ3aWfUb5lG0BuyuuTpMinXKXkadXY4CVj1/BCtqV3UHj+wU2C/C7OTVU69FX8PjKrFy9XEF
	7rEnU+7Ev3TT2/f5qaMSc4GuvYiXVunWcHu9WavXns4aKlr3p46sT2sxd+ZNCuJ3Zuc82I/Gqke
	imuIwoBCIKZmSUojrzq//c8kV7Z0xh5QIz4zFvDFDuHfAeTQz4UFElWwN5csCV4rLK4yJDRZU9d
	wFq55WdNkLyErOLsS8fQephOZEX1FVhrH7buMynURZv8UuOU85pBto++yhciTNPxFWAyAkfq5au
	w4izlGTfQPCgahIx34Ds50L58QCU75Xd/UWtBpsflGF/myqcVFW0WcJMbzWmQf+j30FwM6HARfF
	vJqVzSfcY=
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr95888765e9.31.1798028930715;
        Wed, 23 Dec 2026 04:28:50 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm1533932a91.3.2026.12.23.04.28.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:28:49 -0800 (PST)
Message-ID: <8cec5288-456d-4b5d-a110-f2baee67c54c@clyso.com>
Date: Wed, 23 Dec 2026 13:28:44 +0100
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
Subject: Re: [PATCH v3 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005849.455903-1-dlzhangak@isoftstone.com>
 <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1797901131.6B29CB49.002.4jtcFk4sFGz23wJ@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 1:58 AM, Daolong Zhang wrote:
> Add a refcounted struct ceph_abort_ctx so a caller sharing a ceph_client
> (such as an individual rbd device and its parent chain) can abort its
> own in-flight and future OSD, linger, and MON requests without aborting
> in-flight requests belonging to other users of the same client:
> 
> - Add ceph_abort_ctx_{alloc,get,put}() and
>    ceph_wait_for_latest_osdmap_abortable().
> - Add ceph_osdc_abort_ctx(), per-ctx active watch/notify callback
>    tracking with ceph_osdc_wait_notifies_ctx(), ceph_osdc_cancel_watch(),
>    and an optional abort_ctx parameter on rbd-only OSD/cls_lock helpers.
> - Add ceph_monc_abort_ctx() and abortable variants of
>    ceph_monc_{wait_osdmap,get_version,blocklist_add}().
> 
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
Hi Daolong,

This looks good to me. The test results are in my reply to patch 3.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
