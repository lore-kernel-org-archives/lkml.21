Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998910;
	b=Vz9mnk76nxqHD72tq/JHvKGUNaqbRoDDl72CvX4OpPXB8fU7QSZhft1TTKFu/bp9YoP+
	 0oQ4270Gxh0jACT77tS9fNP8qsktoATLh6ROEmxbc+75WyrgOuC2hso1quhiqPY06/4JB
	 UMrqV1XZb8EZnBjeb98O1zW+kvf1X2/3Pfl4zLfJb/80BT5eayUA7A+r7bVzA6WWab3yV
	 7LVkd7vbFSuwzPYSVNw16nkSLqB3yeWrrZtL8BjlHaReoeD6HJlDgdGvLRjSyhgxdiE35
	 AOQBmhu7wEgTmk32BESXphNF040h0ewk+ep4i++bvWCAMf3T8kHK+7ED5tKiug82kOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
	b=hEenTM01p4e6wbv220DSZIPEl3ujdaBOewTXEFQcMckDxgyGLsLPCZFlvzz5PKOy/zey
	 9BnLyTeAHs1ysZd0fnD1dfeLXLLrYMmgF/gEWw4xsi9nn5iZFnuGbgh3qNPHbWcqbN/0O
	 q66rlr1UVuDFChdV4AOLv/83DpwODhDwcGs9grrCrpgqGmHouAXU1AkjfiTXqPfEITDKB
	 +GILfLxWlNzaYqbAlu4Qo2R9fHYpWIqQI6UbTMjXzLHTwslEn/W7pjg5VHsON5GK5sclO
	 mVdsYgRgZuSkQypwBaIBaBQV93NO5RSa+ko5C2lQ+9Sue7D0At1A3lq9upybJ8N6ezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7AF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso2460216eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998909; x=1798603709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=g12viicek645aeEZ9AmcTCuRqAnUCLFzqNa3dbGRJPKk9K8ILdB3qmDzv0id55MTjB
         2dhq/XNrQl0rgHvUmBid9kpWhp+x62aAQPggjcMeZLB3/vUJQsEDCqIysT/o5jNx0j/j
         zfWgJgq7fc+Y2BYZwZ9ViEq6qeGnhi0sJczMSN1ZfxU2rk14MIdCanEdsYTC+xhRRKla
         0l68a8vMCKlGsAIbgGtAvMIXGookoUAA9clt/hWOh9R29aH/lyRXWs40ogdRlC8ZbQnS
         bJkG+dlTSjQzM7PkrilGnSCfd97yvrjuirLLuIG01mO/zWQHcawkKgGB6/y84AL06/tp
         4nYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998909; x=1798603709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=QehnWXGd/tnHXrGB1vH3ar3MB+G4bZKK61+vzWqoylDmPlsBasw4euPezzuKTsjhcn
         Ea2tCwU/Uzpgf8z+Bdzfc6s9dAyjfOFKND+eh4B0LPEBZaUOSIXvlUtB+t/mUHmkbsYN
         FnRyrWJxIOyG9u54cYSjRZ6b+uZWP2ZEcJWlW/HYFWfGUmIcgI7GzS/I2oYSCcoJJlH0
         Yk9KNuCIiKVbwHozNL9lTUl5Rh57r+6mDGzqnC911KD9XBX5tS5zkVzz4gmTxpmPY9g3
         T5JHYBP0xv7+C5J1JMXlGPwL8ok/clc6N7NJUoI1ZHEspgGCHOdpIjHLok4bp7lPlEeK
         OH2A==
X-Forwarded-Encrypted: i=1; AL+hErEV3n783mkiopW9HhZgxUIVXRR/XCXUMmMqy3g7WydlAY9fUC2rrEO5q2JwmFDfWiGP94DAgRX4Vsx8UPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7oFjqB+n6jMXgr+sKcoEuEY4AXUTVEzqeyExwgZ3zIW+up4Id
	10hpue67AZeJKzLnOaIpRzRwQt7HW7dXGwlSgFv+3XdzRVAEeJGK1px3y8x/g90QWso=
X-Gm-Gg: AZFdTZceL1mHT9xoTgq0mnpikRBq/5gcAu9hnYU3Yrl3O5GRTCu689rRAqBB47WaGc5
	f/xxjNewe+SRZF1I8UaubGcTCzWB1Qt3jUSYN1sLNP2k3E447fUk+FY+s6N3xd/Ta74LF+SM2Fz
	IqXcc/jWwh1HFvxTTcXWl/UJMy+svZwofUywvQLE0poarH38C6n895sIiDa0XbdKMCI/yhQU/Ph
	dvxGQW7rBYObdHSD5XhqDD+OoX2KMQdobeheZl4PjofMT6IzMYGQ9pI+fZ0ypdNzG9i80hf23cV
	3DtFSbRxihr24LGD5lUZVLLZW+W2TBKUwYMAoqS4bHQkdOvmBLvLSeuT9VYvFM1VhIkOg8C9Ccj
	RY85bdcUMD9EtDzOfTmUEE5HWI0c5wfz8G9O5YtniSP+Yw7AyUl65c/YzuHHS+dNNWJduQVGB66
	vpVHTP2qVFFpNO/94eFDx8+2OnjUIBQlf3G7wXxDcT/3yIGAKzS2WcxCqfY058tGn/pLi8A6Tbv
	MbCdbuMvzB/yNdcLUGUzJwYgssTurAijAw6VNbj029xUYNiWZiz8e19Ewy+LyGP9aaJnZm2W0oz
	lDC3O21zgkSE/+tPUDH3YLRbvCL1iMMFFH1yl3bUIg8AHfbWiNyPCNCPJa/JDehb1HNbmiRieZ+
	V9xHu9iBETnsi3AFm81Gc8DDk0rIMQp//T0WDAnU7LY9V0+WJaTHfWp9fK2mv9uLTeCSauPYT
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr3527347c88.29.1797998908658;
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36563742c88.12.2026.12.22.20.08.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Message-ID: <78ce2480-ec66-44eb-8aa7-2d7a994a74f8@kernel.dk>
Date: Tue, 22 Dec 2026 21:08:27 -0700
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
Subject: Re: [PATCH] block, bfq: fix null pointer dereference in
 bfq_end_wr_async()
To: zzallirog@gmail.com, Yu Kuai <yukuai@fygo.io>
Cc: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>,
 Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:59 PM, zzallirog via B4 Relay wrote:
> Found with the help of an AI coding assistant (Claude).

No need to put that in there, if you want to put it in there put it
after the '---' at least. Not relevant for a commit message.

> Fixes: 5e9220389920 ("blk-cgroup: skip dying blkg in blkcg_activate_policy()")
> Cc: stable@vger.kernel.org
> Signed-off-by: zzallirog <zzallirog@gmail.com>

Haven't looked at the patch yet, but with this kind of SOB it can't be
applied anyway. Needs to be a real identify.

-- 
Jens Axboe
