Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300581;
	b=LUGa/I+G/R4gTUnaBCSpSMmQhsEWi6WSR1qU8XgetddzJhai5rEwXFy2FCt+iKfwxo6C
	 ZhgumFC8okhZSnPFzZpwjeN79/gQRcxOhend9BSpyfinvCTGz43rrqbrEOcY3He7btP7w
	 vshoYSQVgdwv6CapYu6MBY9cGxotZ+5MApMvTDFjzNXspzrxzZBglFxMwrUYD/PyUYZ5K
	 CZ+azPJ++0KhyXZs2zvaipPPzPV0hN0m02jp1eG8RywbOJuAVMOFaSSMeE5lJDCzdgjUf
	 0QUtVfT75YYmfNDOlSt+mfk8h2+A2GWWt834B8wawovd4LASitk2cK0LuWbBvBZEf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
	b=NhLz0pzZz7loZGkPYaRwgZyK19XrPSCU8P+UcK+7jLsaJCX+iGUIWgoTgkLe95BvNT2C
	 yUaZLs0UGeUr9KbFE9Z+g00+ccmbpnsU7lK/hSDufmQn0TrwGo3R/dw0ECG/sQMivaTt0
	 ywBfX/f4L68FJOyI8SfMFyXUOZnyiXYly47lEFcH0dCjdb/tDeoYIrV0YgP9c63PA8Rd1
	 a4WnqFQMuUfxIgdVs6hWykO0Z9/AxDk7QvflaNajYBsEQqvkZG2AElMChGoxlb+jb7pR8
	 GNU8U5xbon4FtX3wip+kW+QUKq1UNRmXiUaWka52W+Poutaj2IlLwmv9ZjuAz3dX2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ3EWF3P;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29460606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29460606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ3EWF3P
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3c73bb1c3so5094a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300580; x=1797905380; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
        b=sZ3EWF3P1sw6NGhO1sGH1xCCt88IdojeNcF4qzH4ivg6Ftt+H/b/jcpQspsj57cECu
         J4Y2xsyvvDfJqHX6bTEWL15iWUdjAz0ZM0Z4FnzPYlfdv+/Q+mwg+GSkyvpDftaGTKyl
         Ac7VOqlHzNNmzqIOchfuWYUoqH+KwgPr61+sDvVu8HbUWRUgvndEEXwOw+KHjc2z6K7/
         /OWs8uKdgTnToYcj/lPjmDuk0Fe3VvkYqDV+lQgwCYJg+wU3/J+I54K0CKOaPFN4H/Fh
         IfAokm0cAa8Ro6zJO6wuHEkAjhDLf0XbO8jF70KgSXhMfuKQW91eItpyUoLY3pgrZzFJ
         aDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300580; x=1797905380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
        b=K1/7gqOH7lNrGAKM7EuevezyTzNjSuZK5oAIa9QBrodHUbglXzLSPjBiBCByV9zAaW
         NyB/5qn1oV44sfMtRSBRFxIE4jfOIzeF+TFCn6B2RfveUAT4G+sTfvvoRU9ag2qfGP8G
         IbkrQ302sQQ46q7AObunukFHPKb6OnBf/6FM1ntlY0CsLjlZbRZz23lF6WN1YboRro+r
         79lcH4y4NoKa6bwgLNsW84kX0Le7GxoWwx/chYc4ivgfYFcX54anugpunIVBsF1IcBTL
         AD/JOcOCIjqyB8Zcp7nyMD0XZOYFZ9iqrJLpRP68K59WRR1Bj5e9GjcjCKSE4wuQell2
         TxZw==
X-Forwarded-Encrypted: i=1; AL+hErG6jdy6Xdx4u/YO46M3EVqcGRS05Dp9VdogEyWJlKjngxk4KNN7z2c+rk7rY3dPLMAJ34rOIpgZPXyJnA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUJIxcXvVzet+y80UDv/Mm/mV1ge5plYJUkeyeEd9Tsf18EvD6
	efXqVO9CMba73Upjytau7XFc02KhZ6NvLQXrhopYMuUp1PmT8MUBu2qn
X-Gm-Gg: AZFdTZdSz+48wMCxDOjZJV1uGuqOvjU8rWV2+DCmRBPggsl0mUPk2ORtvoiXIFy3EdF
	W+uSllajjcqLmLP+vtgDrY6NBewRPUhr3X3IlGqVV779LyO/C7+BUZklgLDuMY3JFODpjtEVBDA
	Kd/wHh90JJdA4y/W3q/AqwFMTcSqoEypWQ9nmd2DxPEsGMpPelflxAW/pohbZLUJY7zZnt/Ngyh
	Zxweq1AfGEIixfTBgj/dyhN+um9HLW8QxSA1uOWgAEsbZ4l5+IWRztwyrYjtILFZ+9Io4/c5+sq
	guFWe0VJAQy/K+Ff2Mywl/vxI2Ouma4L3Ztgi/rLt39CURHq1Ekmz6LRjUMd18F0vtYBlxafov0
	98yFBYVIrjNvrd+8Utd0rassj27qIk14QhIBfkAykOoyqt+r3ie/n58ioqRnZgd/45kHFRH0+Ay
	Bjhz/R3WYWIyOYUaUA/EQVPX2MUSP2WiV2/hw72pyb7U3VPBmhcKd9tAhrWZ/UCZ4kT06B4Roc8
	GRwskz1I3Iath372aqsfkR4nI3uPwwxcHW3LY+rs+DLILhWytTD/nQp+YAnEuJyOvdSAkyIxc0s
	DC4elqhmi14uSKWaMzod1E9YvE4x
X-Received: by 2002:a05:6a00:7692:b0:8e6:5947:6df5 with SMTP id d2e1a72fcca58-8ef4dbb461emr770121b3a.2.1797300580377;
        Mon, 14 Dec 2026 18:09:40 -0800 (PST)
Received: from elitemini ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm206882b3a.10.2026.12.14.18.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:09:39 -0800 (PST)
Date: Tue, 15 Dec 2026 11:09:35 +0900
From: Masaharu Noguchi <nogunix@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, Kairui Song <ryncsn@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
Message-ID: <ayCfpdLcUZ6T8eId@elitemini>
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
 <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>

On Mon, Dec 14, 2026 at 07:51:45AM -0800, Yosry Ahmed wrote:
> Please do not send too many versions in close succession, especially
> to just enable the changelog. It's fine to note that the changelog
> needs to be updated in the next version but not send it right away.

Got it, sorry for the rapid resends. I'll avoid resending for minor
changelog/trailer fixes and just note them on the thread instead.

> Yeah I think it's possible for this scenario to happen, although it's
> not very common to have multiple pools at runtime which is the only
> way this can happen AFAICT. We can fix it as suggested in this patch
> by disabling IRQs when accessing the zswap pools xarray, but I worry
> about having IRQs disabled when zswap_invalidate() is called. That's a
> lot of work to do with IRQs off and I am not sure if it's actually
> required.
> 
> (Adding Kairui and Shakeel)
> 
> Does __remove_mapping() actually need to use
> swap_cluster_get_and_lock_irq() to begin with? Or is it just
> __memcg1_swapout() for the swapcache folios?

I'll wait for Kairui and Shakeel's input on __remove_mapping().
Thanks for the review.
