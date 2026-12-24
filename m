Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077933;
	b=Cyogjv8JYtuVERYcgiqGvk92oDTEiIlZifUpZKD6DnGb6QpDQeuqU48Ob6vWe7UYJGGH
	 96Dd0lERlrwEZxyfXRr3BMXGXXXeBLqQocgHNyTBjOW/v2fN7ohnOlhFcLgN73q4co/Bn
	 +vrjtI6c/XU9pwJVFDj517r9mTByClNlS/MyHMlEj0kgzipDejzUIc0ljCaV08JvXW7rf
	 dBpaLbRpzM+4UKH2np5lMcX5/0F/RfHNNyWkndsQ35UcgYqgYpo+wf0/ptjVjpbq/JpzX
	 XgqXYeMrEq8LetA/ggXkLTOHsGZdGMuXhXTnsk/6KhPSsNgqsTKThsA9vMWGBlFSrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
	b=pI/2Yjc/JdiDzpYj7m5w8ca7San0mvbtecMCDFnAFBKqalDBkGzz9gNq83PU6zhUdgIO
	 oWmxfPXefHJXyrM/GBdkEkXFmNGmLOkRjCi3Mqsh4XRVRWbXIsWYNfwZ9vKWypuistabi
	 HXmcM4kJaijaQnOSw1nKBMFITXeeFfHOx0D94d8fME5vFxdLBfkBgKlD5cF9SKE1toCQE
	 gRqy5Kwiy7nnDA5Yi0irakAL+ymiHFvusHugyqZEzio/7pPDPUq3SkGmoRy78mepzUIz0
	 Ak5FZctf/INZ6l5ES2/rvIrqLCKxR+ayTfGXO11oKPJ0aXobKsTcOpwrpjEaw97HtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lM27GNO1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB99606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lM27GNO1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so18533425e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798077932; x=1798682732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
        b=lM27GNO1yykVmuwEP07SpFbaZ4YrYBbn8sfIa5TwrfA6yoZa638qy9LJqCn7klSVgB
         462lINdaOhJyUk20bYVA4zfn0lNijJbbc+Lv14acX64N/5rJ2sFB1BNGXzeLuzdpE//u
         DGsQKlhMO6v55U6iRbYX/IvthX/EYg51nfRL7An0iyokw438JtfyJkBFY3wvzgiZnQzv
         WT8qaIE8+j1VLyeqFI4f0BsKoML3UBVnK69i1csYN015uMtdDKtWAACV//v/MnZDI9Bl
         JuQNVj7L91xY8LQW8EF0Q3ZE1UNNVZCHgfLgtz5AT4t6To5hM1gT7/5dv7lJFIyhsQtt
         T2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077932; x=1798682732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsQX+1cH5ty2aVMbz0cTGE/C8++4H41YO4FtF5hJvnM=;
        b=Ps7j+s18RrEY72HjlUCqhszrIBRwrzU+nH2bpsoDPH+Rt+RYKMuKI4uY+OjBhtx34S
         jCCsK0uNGZXQGNk/khau+LI08Le8mcgLmjK8LfLz0EtnKCc93stHN2U2HE1PExU+dP4G
         BTxnKwZWY/Q7IqHo+EJPOw48gdvTXH79WMQ2h6zJNxifOgu8WzXyYVCbivEx++3KAOpu
         WDpiT6Ii+BwuCM1IzX6UjTx6S6dlJ01nxRXPNaP89L2sx8TfgRmnUpVYdzbWHYcYRuA2
         aU5yokTZp4mCT1ELywwp1L5YhucriKyfxQtOswQuJ8KXGjkGPDUvp5S2vJjN1PnyA7Nm
         yBRw==
X-Forwarded-Encrypted: i=1; AL+hErHzc8b89O/y2tmCn7PPlSOZoj0LpbgAz3VhpQKqGr6fY1vVd3h0eCyZvZ1ryTnYYK53I/yJsrtPdyTgBTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDeedNsy84sUSuq2JT7x+szREQStim0VCbvygLK6eD+GVndW4c
	QWJGpEqYBZnWvRFDof9BTJnMeSnYDcqkxc4VJD+035/TOPaFIhCdux/WSsYHjLJXYMg=
X-Gm-Gg: AZFdTZeV3wG9ta/+At4uXWIG9dgduIu0GU9uIrlWBahjhqT0yqo2YWhbYr6c5k79iAQ
	0t+xThnYzaRFjwXGU5TRtX+tZfVHILvSQ4AKKK93dSsLmxUgI4+mUTv35bgeLA8NvVRYqRZkKLn
	7KTy5ykB98MJzX79W5UrrGk6TZY+yg4Q5hT7mhFn1LwAKKZgs49hFJMIT3R4oeEOhWPyGnKHmdG
	2nuyi4m0gC1ke7aA49AwOLAet1rXJ4JspqbUFhz/PfOmCk+rBURAGy4UJxQvh3rPxW1WUGBI7vD
	O2Jckh9it4e995ITqyjbzWjhW+Q2AMcqE+8szxT2CiiPAgG3yDH1700OeclN5L/C8cnXVZzx4Sw
	fhk5qntjNZhsoKeo7lcL34QKT4vOQRYTzNO1TKKdG9EXCT1WmURkLsUDzKZi7v+MwzAaZjSUEQ5
	PO2NVSg4azndMw68KVFmclyCHbF3gE9+UPqATdE/VavjbQefm2nFpF9IVDt6cgiAnYd4r1E0R3v
	yUzjqAim2Ja3x+wvykQjqT8e8slv311v0TpxVuBcmJmxG9LOiWfUxUVMzxpaioAcbeErq1nF761
	bvBLdkPqa5wMeEnKlVOVQZXk3lZ3mCkrAemBo9o/Oz04HhbyBeaiWHTtQ0JDrZZDJLqGOBFy26A
	P7THR/Q8iY1M0Q0P48MwX52lJhhlmopeJP8MGZWR87k4Qv6NkPNwmN9YHBX387UEwdbY5hFLklg
	2y8ReLMXrheKuK9FraPRFlDmocpTa1
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr134801265e9.1.1798077931737;
        Wed, 23 Dec 2026 18:05:31 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm103615435ad.21.2026.12.23.18.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:05:29 -0800 (PST)
Message-ID: <68f45a12-5130-4ca0-8d7b-bf604b95dc1a@clyso.com>
Date: Thu, 24 Dec 2026 03:05:25 +0100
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
Subject: Re: [PATCH v2 2/4] ceph: drop dropbehind folios after unlocking them
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
 <20261221131950.787808-2-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-2-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> writepages_finish() ends the writeback of a folio while it still holds
> the folio lock, so folio_end_writeback() fails to lock it and never
> drops a dropbehind folio from the page cache.
> 
> End the writeback with folio_end_writeback_no_dropbehind() and drop the
> folio with folio_end_dropbehind() after unlocking it, like NFS does
> since commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE flag
> on the NFS client").
> 
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
After a 16M RWF_DONTCACHE write, cachestat() still shows all 4096 pages
in the page cache without this patch, and none with it, with and
without "fsc".

Code LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
