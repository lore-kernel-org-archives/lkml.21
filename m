Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796183342;
	b=eHFASfEVVloN4erWGzJiLze8e/ca/HQIabdUkshAVH/Am3ErSfABVaqtjjGHRzR4W7Ff
	 i6wCklTGvKvdtrLo6lhsdakXbTYCsMsp9W2XPz1XDdDdKxsOektdfDubGkRMzYJBi04+T
	 x0z7zdHTQo6xv+fjoocbC3HhT356XIGlk6FVd+H6G0J66qYHnSdxPbbAusgypPYkz4VJi
	 6WamzXSmKXsqKVEFLOANcTOK6b+DzgmweaCsHYcOIjSrtEU/U1e+koXa7J+IGMKHg4MYA
	 JaZqjf9ww4wehFYct0ISWS4t0QaUVEUhvn1tJF0Lo1ohQQh3cqeesVP7h49d4IKWDew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:User-Agent:X-Original-From:In-Reply-To:Mime-Version:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
	b=jiXtA8K6nVnCBqvq/i69En//0Tp/bRWoxShZ0p2ovwVH2hlBLu2RcV4ejc071JeZ4hW3
	 PALy1SbimmsVEZ0VZHOqdn7Ci8qkmz/FSY5wQxo25GBmetfomU9vjMOmepEmrdsA55iSp
	 pmEdipflazw4hWSIeclou94jWyK3gZXr12fRD/502JAF7whW8UHvicfMsfWlbyN+wHYSV
	 0Wqab+ors8cLNT5/CXaaLo5KvXAl9+AUp1IfQCVgVpkUWXYM5H0XE3pzkHckRmu37Fn5l
	 s0gy+vBLGMZu7KKdWNhF0ZALInk1fLvKYgL0N85bc54oGT3Ua9Ey/a4apU7L2mPCI+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ;
	arc=fail smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7022F606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7022F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4ea3c5afaso89525757b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183341; cv=none;
        d=google.com; s=arc-20260327;
        b=UIiU2LJE67pv3qN7Kb1VrcXoAXwlGUpcRSHLij+SzeK08424khe80Rbxn6PSm6efSs
         9S+qXSvC0RsVnVG3KQhZ3/VGZdmOpv+yXaZw2p9ixx25/4g38+pzgbZR4aQ/ocnOATQ1
         IrSHTUMDQtRx8HJ+QbfdOzCvmG5/Rx42kWrDNfhq9wv3czuWH85f9+67iFHeqwLQOhE/
         tWoiAK8vrIrN9sTgkyJHopzucFveI3HAUJoQL8S+764gRkaca1IYeipakfjA8RLX6FKm
         OkVZBo1tNBmuYoYKH7AyRRy5kmK6yVGUF5ky+Aqv7aM3LyiFmk3ApBq/h5+QCMpM6OKv
         FNUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:mime-version:in-reply-to
         :user-agent:from:dkim-signature;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        fh=cRxgBV+Nk+r+doKtSCn45516DVc/S3rpnjN81jq2MZQ=;
        b=syay6Dm033isPLkaB9FE6h13ex0MVbGWwfuRwWOUYs2FN6mAgyhw2VYR22P/9+6FnV
         z7XPjgzRRAC/szV/YMctmeq2WM0qwSU3esgPFaPgwdxhOMp7YalziU5utRVOU2lWzVTN
         OQzFjn4SHKwMryGK01BFzbGkzt3Q54F3krdGr9tKo7griKC4Zqiidk6B9mSGYxod9NA2
         sAADRkqH+eWOkmnClSrJBJ1+N4uSSZTwlU1NcsgZvOZrgFXY8krghSkvKVkOSHBeffjc
         XH5l7fgq0rkkKwKxqoaqo85YXjVXCyHxCgKaUoBZr3IqIudrG9xrHppus1o/GbqyhmHQ
         mxtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796183341; x=1796788141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=D+25LlHQSl+a/8F/1Yz9m5v+Ek9rWbhs/juc+urKiwmkYlTdS3MBRva12CdnXvXXtV
         KWYBw2LgAfEDJpiQL1ctQRU3ln4QIz2RFck1cbYPkqExyaUyRbn2z3yFXWhxcgpqXsih
         rUVQ4dIrYI6DHRpO3UiF4I55oRlTQdaE3eQCBAr9BfI/HjyQqLighJtMBgx6vNHcufrH
         OqE8WBnURRaH++RLLiwe/ZMcQPlt+VLyr3FZq8naDMJsgv8B6nDSipFX66vLFqDw+Hez
         2r483gyx01aJNI+ZRSEHqLkK9gC8G9syh8la678Zzos/rGMHFm5HTqYK4ZdHfYgozYw+
         gKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183341; x=1796788141;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=mk90A57XQr42cz5oD7hobJPekkNMW6CQVb9+TMjsygbUlrk8r6FY0jpCDVn3MiXcs+
         7WUw9xfE1SdIm5EIZv+KbjrTbLqgmNAI0zDK94oM31ccx2Vip/dtU6dhlFpIKZSwJC3A
         hjsl00mLk5U8Uo0QAkP9VGRV2BslUlCfnXfE7T6MqXP9qWAbekqPeliE3YptagbzfdmD
         1H3aKP0i11Nh/0Jyt9K524V/EUCCiGJaXM3O5/DJ0ixHKlYVlntBcENL9Po+mZR7VgMF
         811+SRWBG/SGAv00onrpZzDkGfl3CqNN4PyxJVEoaGO1t9Cb74gkAJOeExtYh0oDWYY5
         HVcw==
X-Forwarded-Encrypted: i=1; AL+hErFS7D/DegXi2W/X9i9SqcnEGPOpbrX1G5QKkNsTT09pA+FONVtUYRuEinLm27ReNX/ADOCbxNn4ZABCnpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+D4BPMV9eR/LLDJ19MRxLRIox+4F4PyeXxZ0Q10ojedk6jk7WS
	onid1ssjvVUSXx92kJgmJ2fkIfr++sWsn0ZQid5QZd2OIwE9taKxQGvYZ4Hb0fe8gvEeDa+YN5H
	owebIj5C+z9LQXXeccLX8/XZxk4tWXeeeeV+VxT5tZQ==
X-Gm-Gg: AZFdTZcjHXNz7kfZAe6yASKsFIzYdeTE/AyH38KHD1Er7gXzpjAKqgAy0NR3Vllmjvn
	wrrAVoqBGpfMCukRyvKiPNwrlvAfiLU28r9t2r/L3lQMfoufoaGdLI8YIcn7NqPZ3JzYBEQQFIq
	18UD20oWj0FjT+ZA1OGYSMoCeAYUQ4S0ChyhrBP8lpC0qLM9xeA77mGGFicQ20GBxvjauBTCw0r
	Es6GATAVGjrpJTC9+P8vopf5FcE/eJ3gLdttaj7+hhtPg+Vk2oXddKR+sV4KmDs1jy+4ofbTBIO
	kK6KfOpmigDW6zIDMZ2BJIeqGzxqu8BJRPbOGim/+fnenNowkn0HAiLZtCQ7KH+dXiPObChcE/d
	WvJ/FbELTz4HIxaZPQo/EMgi0Zn98lceiibE=
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id
 00721157ae682-8b5942b15cemr76722667b3.58.1796183341268; Tue, 01 Dec 2026
 19:49:01 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:49:00 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
Date: Tue, 1 Dec 2026 21:48:59 -0600
X-Gm-Features: Aa3M54o_WTgpanL-dLuISYpJN9bpyu8qbiQw_ZanTdHMLyGH7DTKrMHf2mkfilc
Message-ID: <CACnXVneq7iv-apbzhTsUotqqOFq9R7Paj4KCYpabJ2fUfvpJMA@mail.gmail.com>
Subject: Re: [PATCH v13 00/11] riscv: add SBI Supervisor Software Events support
To: pjw@kernel.org, himanshu.chauhan@oss.qualcomm.com, 
	Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, 
	adrian.hunter@intel.com, james.clark@linaro.org, will@kernel.org, 
	tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, conor@kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

I went through the Sashiko reports for v13. Most appear to be false
positives after checking the relevant code paths. I've addressed the
following findings in v14:

- v13 02/11: Keep a valid task pointer available during nested SSE
   entry [1].
- v13 07/11: Validate the starting kernel frame, fix function graph
   unwinding, and share the user address-space checks between FP
   callchains and DWARF stack copies [2].

Thanks,
Zhanpeng

[1]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=2
[2]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
