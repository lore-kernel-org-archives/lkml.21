Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446779;
	b=T2shyayIY9/OphiA9iNkSxns8Qs/dTFdUQ+HEVI05ameeX/7irGrEZxx3bbmzB8Z+X3f
	 xaK9mG+C9xPZly0vkargeFNJkB7t1rMYTXxZ2zR/8Iw7j2cHdapU/WccMAl5KJ/iF+anu
	 TzeAGZpxXaMa5JTuy63wi2eKEoT3DVbUD71xwmwOqhPjqqQfiaB2Hek4BTJ+TvCPDNR2I
	 HDpaNRaFWnI25oRHa4t9CNyizIOTbGBk3phFi4Wun3rD6eTr0SSn5QQZ5eb3fMs0aQH3Z
	 xni9Ko9fojuHgTSiISxR4bw2nP+i6qJMe/h9fDGHUmkJ00iefUHLYbQHLVn3vT7MFdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
	b=VMduwFARKIhwvx+0kEpUlQJ9gQ95Ck4PfADYaY0Lg6fbyivZRXLT/4POFEW4kd3qv8Ye
	 KPDuai/vGKrE31Dcsk1pv3LTqPUnhHfEniu8DKmaXFoRe7A10Z1xcX5slMVhFkWqDuXVn
	 W8Xm+VQeRROm5eVad+aulmXmNpHBtRyKbbIVSTtNFWDgpN+5XiNd3Mm4GHJ5s7ovHYpdO
	 3dhQyA1bes/UvDub05eELCk7YamLbSsF/H5qGswuw/MezMqBFv86uajD4jh+XvIJxXIxh
	 eqeAoRlayJa55Ap27WHJvDrtkR00Ue6dLyZzHMDzyRFBGgo470ZnrI4kYZrl2dE3nvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ikhkjc1+;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB973606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB973606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ikhkjc1+
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f026820b37so693106e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446777; x=1798051577; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
        b=ikhkjc1+w5u7opFZCElSFFPwCHwee+9QggAlfhTw3rwDFnSNtdAs7pjZAfBKwJSd9B
         5iWP1WNBfaCrfy9hts1r/EHq84xfoWkgue/jczaZ/xocFoANYfp/Vcypiqr3d39rbzwu
         7J2+3jbHOjeAXkWXK1Opya8mFV2I03KZ0CCo8J5ubaVPUWxnxOfH9v1vI8Jq1Rnii/xm
         lHcbsAeFjNyfsaY50Qtg3seIc4aVE5vOW6ZNuSL4EkbFICPs9QLVACKVBO2qXoJFSxC8
         nnCxQ7GrNqvmz0+IemNGBWEkfM5vMYl4+GjhW9qw+wizpVkwjuIrsHjvaeyrbrF6rwNd
         NX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446777; x=1798051577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
        b=zPe8VYD1kd1/LPrsmdUI+bn1SshGOh/fWaNe1XaxmGwiAnQdwHcT7LSpdKipN8TYG6
         RNQwFeDcCSvRAJmZZDRKy+7hmuP0MynOLHADMdOJ5sCVgWC5mVOZcoKPn6NSKZwtimZ8
         TYtaP5+AvLW85ISCBbfVJkqv84K1GkwknNEGIj/FVQ67RU5SLK0T1aqakW3JTFCVBVVg
         /M/TAUztmV1Ez2Kn+h1UpU6raPNSujZNBRojIOm6RL67jvSjcTyyBwWWQKC3jL/KDrGx
         gx8wVYczmuhFhpVR3rMVBypK3oFWS5VCkCcQMZVmDZIXcKIi1TMbaj/tPl6+POHq5HFG
         v8/A==
X-Forwarded-Encrypted: i=1; AL+hErFaMONoMChDV5wzlbA83kOkASR8ISg9JNTR0Tcu+Rvj4KEupab8DmST4R79EXKEwiadIFfllTXRzpqgqjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7BSYRZFurVTcBxHOqGHhH+RViF5DlJdIcKh1t6+Thclq9LOk
	7NNqJIlVKFGLhJlcKriUAsrYCxSeIfVP0tpJm5d/YuHnNMxZxoSlEm5RicN2IGJfHso=
X-Gm-Gg: AZFdTZd3E9aE15xMNXTn/AHGaybubyfLuWdY5zGsrwcIZDEy5kFHgRIqk8K/FzGpRya
	GoUBqeYAWWwZSQ9l9+PCq508hjpzV8vcqRzZ3dP2aQXcPET25Ct5TQZShYLM9a+dIIr/zQ/mFlG
	Nhdf8roYa931ByBQBhQqikdyZoQwkNv4VJGhIVJKiJdoe/4o55bR7XEBJGa+dpM1aKTmXg5ZNan
	j3AQGvUNsMDrQxf7+x6rOkrB+a5DxbeQfNoYsll8OCQHSQdCpeu0hyh9qklDsqcOd8uldrri2A+
	lUbYueFAQ2/P0MxvEBXdF6T35wru3KSKnWnZPmfr/8z2Zl8iG7NbUD0RHw2OOqcybe/vEW7qbt/
	8QHjBSr0LtscyPLpBRMhWqGqPGKVW2VUbf+aVSvy/N2e943+qDoprKnI0VeledPVvvLGyXgYD3X
	JA+qxY6LIVZDNRG+YGsyl8YohQLXASYpI6tUKLh+Ve6vLHBXwkgX/mV5iQtktHK0OhA3NQdLrpi
	IoqACZgGhrA0qPWUFOAjxCP8s/CxwZTR/3ayKtU6Fr8bsoNu0OPPt50/c5bSFbDq8JqOBK/Ul1E
	duFcupBXRV8cvXmTHdSSm+OaWTTQnbsnpO+YUBLArZg7HCj9vq7yh574iKy1tbVmwHG3l7znH6N
	u+C1QkhDcv04JMR+Qqxxn40st4jQJ1ulNcpWvcnD+IqjrbW5GF8+ElttzvQ==
X-Received: by 2002:a05:6122:f92:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f1ab3cf940mr2165244e0c.3.1797446777651;
        Wed, 16 Dec 2026 10:46:17 -0800 (PST)
Received: from gourry-fedora-MZ035LLW (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358467bbsm24455406d6.39.2026.12.16.10.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:17 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:15 -0500
From: Gregory Price <gourry@gourry.net>
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Xin Hao <xhao@linux.alibaba.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>,
	Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>,
	Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Message-ID: <ayLcd0APkdOkOb5l@gourry-fedora-MZ035LLW>
References: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
 <179744658784.1830275.14457948888165346776.b4-reply@b4>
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
In-Reply-To: <179744658784.1830275.14457948888165346776.b4-reply@b4>

On Wed, Dec 16, 2026 at 01:43:07PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-09 18:06 +0800, Zhiteng Qiu wrote:
> > With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> > across the three seeds.  With balancing off, the changes were +0.5%,
> > +1.8% and -0.8%.  The last two columns divide the system-wide increase
> > in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> > in numa_pages_migrated in /proc/vmstat over the same run.
> > 
> > Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> > Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> 
> Very nice results
> 
> Reviewed-by: Gregory Price (Meta) <gourry
> 

Well that's embarassing lol, got distracted mid-tag double checking
the cover letter numbers.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
