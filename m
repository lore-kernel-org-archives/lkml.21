Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944889;
	b=wp6fPBYUMTxIMzkIQuLwWbTmg8QoWf9QkWyYspwhNZVfxs1waf2nBHBBC00AWyw0mwnj
	 PM4FDkFILbJ0GQBUqXa3+uNIekv1HTKnJlZkgJ6b2+GvfXNRcqMnR6K1ZpZYbGxGbZKh/
	 bIyPXLdJPeFQv4pc3/wmPRiYAbG/dMbIw16IXSslLci3ZWm+pUHfe4MnfyxIo7GBt/Oxg
	 KeHIp87nkMjy2V+nMGInZojtLa/MKfC7PjJYwqm2t4/2QXATmVT33kwP4ZcqK1dCu4Oe2
	 sbfKy5Kpfi1nmMNbrsRdtfFLU6jq9mgnIIqQczkmV5GAseh5lJsPV8i9ke1PVMBOXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
	b=KDpi41I+bIimuEXMcrZbl/a6wRhgY/8e/krvkVaTv59hP18RjL+AdFEimpXWAMiZH1pW
	 wJjUXotS4rbK52d6jMYhfzOE9qL+nxNab8dsn/r+5Kd/THkujG/3JRBdv74SnQLt444EA
	 NWD3KccJKzzopgjlZftawjblrW7SwuxeTa/QshgQe9YI5y7WeSypsxy1oQ7oNRQfOmrHu
	 g4HCJ/rcgFrVpX2XjRQTqN7xIr7zJs+sRZJB0wzyKDLYyJcRcRixBWr/xUEJslV9o4H8A
	 xs9qZ+R1zklKCsoiBbDaGTqRzxdBbo+R2KuViW1G+Ecagp9P93PkVaXbTaPz2JvRpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGjlID7D;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47905606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47905606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGjlID7D
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49355a50d11so25756f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944888; x=1797549688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
        b=xGjlID7DA3GwMA5j6eO+bF0BzADs1NItchsxC3zB2H6SkAPQR5z0UsfyRsrz5Av36r
         vrh32YVtboFeDVcH4gbWpcPFtgedq3wQWMLvTt92mn3+6+Igm9WgGCuH6HfGyoNGhZ2m
         vdn5SCbyZ2pvaWiF2kpH+g0csnBKPMLeMIi9D/046iOi8LAqVKunJbMxgX4U8rZUTv0N
         FNJsUJgX/cJQgQ3g5wF70K6OhLaMcpIzP28AC4ly7JbOM0gBoY2vfRiDgrg5GHvPZG8A
         gUh2cJaJTNRIMzbmAUflE282A0DFqH20cIKBLqV29oFDHUWBYDXFFbTIdHdqHzRBARJF
         so0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944888; x=1797549688;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
        b=cD31ps6BxSfEhuLXoL0QR85HXxLjLiCEI24rTXlTWASTuGumzvrGbeSd14kk9X1xNw
         Qx+qNUmFvJP2zMy87mLYkPrhKDgEvqB0fk3Q8QTzIqaFhJr4VERNoof5PvhSMVjE+Uvd
         ZRMxvLhCbyP7F1MPNJdExGCv+swE670EbxwzMCrZ/x5l/qn3dVMaa9KW1W7G3/1HT2FC
         XllxNR8qmo3ZlTxZCfR/fylfiQafR9JXthRj/4+DTxA9BD7QJbm/xagDP3J8xphCGifC
         CFUoS1XxPFHWlhe00TM96A3L59tRAHlpUQEKCHMiQsK5cPzYWl2pFZuIfDqJljxkVBvH
         4R/Q==
X-Forwarded-Encrypted: i=1; AL+hErHOaTHWYN9weqVAOHUqlTHx5l79dxmjhaWQEP6cjXPArsv8ty6tM1bklJtyjcdGzQpYe5stpp1woupAfDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr8ZTEWgloy/wvihNv60eovgbinQKenTiAdZnGq7mPF84w2Iuk
	Bot7FPYcCyiq+/lxWyhQK//8/ZkvrFP4q4uP7LLUUUio7iO68vvY/5Iq
X-Gm-Gg: AZFdTZfQK89T+GKnYUTarZq6vGIPmOVYH22iOCzGZHADW5qhsXdbBg29IqinHmRR4eb
	xXT87FHd8ML9YRNUdd1mRK+ljedfj3gGbPYyLfbC1tF9b5vnXA7qns2thpKm1sn4S57IonZtuy0
	YK+jPrUqmgh8qM7AQIayzQDQd2Rds0DrRt6d3QiQl5ley3ISkvCbR03jcp/mfK8vHZmRrgLclKS
	bF5Wcv7wdBSL+A+8Mh3NeJfCB7TuJi53q4epinpIOWVi42tCPCez9hU4TVI0aZJfGxs7EmUBTz1
	hyDV3bhGuOXk7jQ56CLGHzlU669Pu5pF8tkP7d9THwVUhvbzL+S8Row+YV4Ai0M+JuDMmEiDkHw
	ufYkt/6uo8gT0vo1dhIlm36TyvlDrBK2C3jfJlWsGR40cSnftLMtOpWdOkC6iJiSDdxWSuc3tkd
	gjJMdLyCRHnPAJwXfr11BAOSUDLSUo7LKklnyEHc4849qc2XhJjMWtnhfBVfW7quBKjZXECxFKs
	bdPJrgLL5fq2tFvy3DS5pvTU/jy9KFm18UqwFcXYTKrcqhTdoR3+QQT3LVMLNUXBzxaqskTjIxc
	1Qq1wxSyFiNiTpQ6n4DlizDd32uCepYz/iK44APwddezYvkwVftby7IIDIzfActm8LN+7Jtt8Qm
	k17UAVf3fx3VuCwayRui+Ra0z3uL2YRO88/AJ2iTLkW/1hn9nH7NAlZ5hnRToW2A1TJxWVc6Hrs
	rbCv+SHHUsZ6m+ZKHEgUKaD1z1Rcf/al7x/T3yuLb3u3stMqk=
X-Received: by 2002:a05:6000:2dc3:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e33da1787bmr1234863f8f.3.1796944887607;
        Thu, 10 Dec 2026 15:21:27 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm1474336f8f.51.2026.12.10.15.21.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:21:26 -0800 (PST)
Message-ID: <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
Date: Fri, 11 Dec 2026 00:21:25 +0100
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
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-4-xiexinet@gmail.com>
 <179693874679.3148.16785131524602559735@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 xsDNBGpiHugBDADJ5KuJaOYfUx7TGbRw0UE1km4dLnJomCSNtgq2T9BqgZ6TRPEy37soAmW3
 XxCPvhfL6CPLldzy6O6EkUD7/8zlbQP1DM6gUIQUyKxxkb8uR+oCogDKjsxt0QPycP/dR9fk
 SL4qKReprnkOOcGeLahLHzofVdn46mc5igCBsAA/PPSpo1GqsfGk+zYV97rSVa8zhnSXsqZ/
 9DbUfQynZKVqYN4tm1B30JE5SEWDCko95Qw9fAORX2W356MOQJGr05z9qMSy7CkF7bAUkziG
 d6ZSPsGEsel5jYByP8ZvwQ2A8kdKpRy8+zQCaC+vEotTH7Fs7SIzE/Z5mEVIi1xQqEzN1rqG
 BW7KgzRDWjw8lKsoBbxv20nfhUzuZLan2HzUJ+LxZ18Os4zkWg9sxHgMi+AGqn/+0ppbDcOH
 9Jm072/xA7O1MCXLgr4FOP+4PJH1vcqU+0EZVz7KCjrwkdz+l5Ojso2FLXq2MGoqWGShIsDV
 bF1JYpgm4spdPbnISkidUC0AEQEAAc0cWGluIFhpZSA8eGlleGluZXRAZ21haWwuY29tPsLB
 DQQTAQgANxYhBAHOahKZFnMu2n/CxrTrSufyPi3LBQJqYh7oBQkFo5qAAhsDBAsJCAcFFQgJ
 CgsFFgIDAQAACgkQtOtK5/I+LctmngwAlmrGPWnWxDW6PSJeR9SM0faqwuY33TWAE35nshm/
 EEkBgpVVhG4z4Cdy7L+6TG6NHVDnvl+IHLyyOZlL3LQPQIpiKVgo6jHmm9TF6mK+Vo3nsXAA
 uSJYu9iY9Aywmy2JVQ15ttQ0NfcoZ0sV14bT7pSr9zXB6D8p3XA4AQI6IBeLvj993Z1+tPyC
 6BJ+2aWWLBx7xGpFo3X8dhjS/Lm8QoietKbI+ACefKKCDNiM2KG53P76wdXJp52u4dqP6eFc
 +Qv35QefnALoPkOGQEdd1qvUycyZhuaCj8h0AxDu7bL3G/IM8G2K8qsbSJuui8zCSZ9b/QZf
 H7u1nevPOgxyWC1Pep/TbRZ62ktn8lrmWA8PZjuaJJQGjahuK1GgTQZNG+7DB7NwjLr6aXIm
 JirtT4FeR+IUovvL/ll+VHzpGpFbgXz4GTsWsikQkT1huFSB8MRLlWMXdAKblL96L754j8Z5
 p/YV26YTppXI56uJ3XyOwZSrfrK1pfqNIp2Yr9vUzsDNBGpiHukBDACePM1YZ1FvAiFay/2v
 KVDNpuazmpVb1CBFy+rqM9HcuHe+5CuxLd4RI4hb0qmjlm5Vi5M8+AuNB/wi/f8oDuhJwlMn
 v9L0lfgpRRdShnB26hnt2wWwWFgOU3BwymSruxhEYq+eIjjxCAo6yW7Qm+ArZ+riETMI67sy
 ZyLx6o4yRiWxOrh1nhwV/f6PIOl+Iv4yLAG3eFXpU7/EZpim610bKMwcXEpiRkf3NjiflIha
 adoKHV0LCiVNrU7r8TICjjnugpl1tXAR2RlaRcSxmvOzrXY2O/xBLpwPr5erbdk8RCaxUzS0
 kK0hw+/On3Sr4Z4gtLl2xtDkjRh3KQ9ZqMPrFD/5XOs842ueNivwIyAf2kQJjKfJGWc771EM
 0ZWo1r1AthbuM+IeN5QM74rMJxaf5WyDX3ZeqBA55fCJGJ3zrp7Tqeoq8DYufiNkppE9S71z
 Cvxva2f8mUWTlTUf8s33sRD7C87XpT0whKpn1I9/nJB9Kb0dKyRCdcsT4o1ynxUAEQEAAcLA
 /AQYAQgAJhYhBAHOahKZFnMu2n/CxrTrSufyPi3LBQJqYh7pBQkFo5qAAhsMAAoJELTrSufy
 Pi3L/iwL/3aoCeq19Pog3fqisRyEZeX8pXw2GYlrJWYoM0mQ1USaTpdsMwCXaoFMoSBqid0F
 VPrqlH4bSIEEAzVmFPX0NjGhREDMrQ9eR5S9yqSpBvX+hz+xgpt4NOPhbVQmV+9f4lX9TJT7
 GOO3EX2eeokg6ZAISycCAx7srXuc8oyRTJtnUQziH9GXrEeon88LHf1QHg0Z0sL/c7DfDqvW
 9924M4ngQAZ8RgCBGZocoWuXCemSPkfQVLt5DzycSgSQODhbNSEmr+jb1V9Svf9D9k0CQfEY
 cB3uwOHWb6Z/yaEARbGZPSPn89YjXBncQTpgSvUM578b5x3pKi6PjZB/hwtUsRgrWGWoIwRi
 +ZmcHnCzsuo6uuNYX8VvmWqYsVajykjnpjdCGmU89QUsVmrtnDPBrfr8VVJcZPnCJhE595Pk
 LO29Oj0au9kr7kMW5Q+fBeHj5zz6VggAaRRU74/sgtwLODBWESPZ9LqUUdB5L/XbrSq2VDlD
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179693874679.3148.16785131524602559735@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> Is the order that verify_udp(..., input_order=True) checks here
> guaranteed by anything other than timing?

> Is one second enough for the cutoff phase?

Both are timing margins in the test, not kernel behaviour. I have not
seen either fail, and the test passes on the netdev CI in the normal
and in the debug build. 

-- 
Xin
