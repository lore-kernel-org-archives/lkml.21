Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011848;
	b=zfBJvb4zuwK2E8O85ocymrfOgsintWnyUkbiorwzyZwSLhkLkW1hk7pYckHcIicgwXYV
	 f68O2g+ZfZhQxyj0WBos/LF/NqNuUx3oqCffs1t5UlLAhYdxFKZHimv+jnmohXmJKozcK
	 2Q6oegXuslzHI1pf9OkSzw58/SR2kZ/3eDmBhf8TUEh+l1G7w0kp5A5lD2ofkle50Y+y5
	 hrKfxHQMZOfxMkolGgcuM/CFpYc44KNdOElbcg1ei3ySiUWhYUlzwrhd5vKBfEBOSnn/b
	 86oYt2buw4fpr55TnlgImTTsuBNsv4iWCUGDrDO5oZJAWHif0ewx2MTX/Y0iV3EsEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
	b=AAzGSmylu6L0B5RwezqhFPyim5iQy2QuwwhZba7UMDYLJ3oxijK4SGulfE3g8RODG4as
	 +yNj0hzDEBPdDgFX1A/v1ZsayewpilAaVAXkoLTz3Ro8LTt4RWAfixoRLSbS6SiHU7FbD
	 0ftIgprReLgscfqirXPf2uaDMMfw/flb+RPqff+jOseUjMbDUEamuwjrpnnIjFVDgPjZR
	 nNMqUb+d8Jn7un/dyrLJduea54+3H+OI3hjs3sbdgkK01HpoR12SBX+mM33X7oP8kmJC+
	 hC93Hmv1UxRszSb9jGMkWctkH39lqxkNO1d1YQu6n0G/Qev9Mjw2PsEYEGOMnRruHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="zbUlY/w3";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6EB606A6B3
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6EB606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zbUlY/w3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so1313006eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011847; x=1798616647; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
        b=zbUlY/w3ndlsH9N/UhFrkhUJLq0KXfaPQTGeYZzA/iD3baN7BQHnkqjWfFVJJD70G1
         VPj075jzV6nuDexs1pe8ZUJXgC8xagoTLZDlMKeRyR2zsVhMcHH7poAbkj/hC5Vqv1oJ
         6ZS2VERpqyiIfn6WhwtrsD/D3YMuLnz31eW9edMk6i1IGAnZo0alFNIwK9TInqt+Sk3d
         a6lPLIo+DObREysr01lrFm1TkE0edIspNHQizdkPvBTTNDrMJKnGxFILOGE2dKVoL53N
         t4ho6wRRsCZuLP5o02OyYiAjI+Q41ASPus7IKS7TCRFIHraGXTiwOBylbTrdx3XJ6BRk
         LVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011847; x=1798616647;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WsTc2teWU4v8YREtgOv1B3T6iFltwp/OwiZwdb2AFo=;
        b=2Fg7bqcr/pLLx+zspRvSMMGW6E4q1hlvLqQPz+lBVBaS7pzKQ3mSfbacYLEDRRFA6z
         VrIs8xWo5ywxwKvjUBw6QF4mYyH8VlJAj793GXgUb1J6B/33VmRKJ/S3IV2haNc182hX
         vZIcQYGS98luUZeT0F8MbKJM4Pk3HP65EcrSucxMBcgDNRZnSWgasneS6Xs0y8bE8JsH
         kvmlgw78Ai7yoq8hcpe/zbMuxkxyxARG0GRWebsN59woI06F2/WWUAwjSxT0SvSBd/7W
         N8/3JWUHhfnOAaWc/5uScNac0MW4+fpXAKvdU8KowJm3HWzGtcySkHF+kzHp9sIGCEyP
         CH6Q==
X-Forwarded-Encrypted: i=1; AL+hErH1/ZldjnTsntNSPZ1PmfgKzzuVjCWOQ2nOfohYoNM1P8dA9tyE5WjO7SCOeMxD4k/57SxixufAUouudW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEbbtOn2s7SRlB/mbenHSVXRdYNIz4X6TAr36K8YBwJ3HeLrwD
	TghKH+KaeCYwe9SR8ty5HxUbSL/QJ30E8Q3EcoPkVBpx/CCgkqbMESsiD3TaTYcPsR8=
X-Gm-Gg: AZFdTZdQ/sc+eDdRBb/mtUahvdv9QYBQ6e9yjGhZhwxhpXI6PokvIX90XKmMTAEvuDT
	onZPoxipdbkTmeW1Dg2h+STumfN6qsUtDljdBoM37P6p8rcYA27YP6W/Rr/AROdMBwnu3PbvUP9
	mTQyMijk8N74zRouCpYQybKCRUrBFBkYOl+TaaZ0uFkJKYy54VUdQng9KeZ9NrZlXhKzkDoMnRp
	L98TBBNqsLfLA9YJ2rL0UnYAYkl9ziZ1UzdVDOUzkETPi2fe7TkRHaS1+s+6J/bxh+YrZdiSJ1b
	6axn8ABSfwJkPvbsPzT7mnpZpHIXXj1ofcxF6Fosh5Y2PZsXyGq7nMM3sRyzZQzA1Srapu7g3gY
	KtVGv3HK89BXxeHNb34pi/JUOgQZ+zGrPbCuFe7fId/jfXsZF0UJvNmv67dR2Ko2Ms8AJrznEXp
	JMqQA/OL70WilcsvG173hSIuznMUOArEq+GCzDxoorP/9+4qhhVnprlaUbwOU55MoUbo6yqk1AM
	V+slHOIFtQe5Zhy4YNLUhZ6UgxzpT7y34jiGJc2hEFhy7gD91YYVDycs+ZKPn6qA5cRzx3gXiHB
	1cpLAC680yH0g9Rd+Xv5VIqOd9Hd9kzHTFQzj2l6ZkDCZlo9YCgd
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr6939740eec.16.1798011846484;
        Tue, 22 Dec 2026 23:44:06 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm43019656eec.12.2026.12.22.23.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:44:05 -0800 (PST)
Date: Wed, 23 Dec 2026 13:14:02 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: chuan.liu@amlogic.com
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v4 0/3] opp: Add multi-clock support for cpufreq-dt
Message-ID: <ayt7wr0uPS4H04AS@vireshk-B250M-D3H>
References: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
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
In-Reply-To: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>

On 22-12-26, 20:30, Chuan Liu via B4 Relay wrote:
> This series aims to extend cpufreq-dt to support multi-clock OPP tables.
> 
> The OPP core already provides support for configuring multiple clocks
> through the config_clks callback. However, cpufreq-dt currently relies
> on single-clock OPP interfaces in several places.
> 
> For cpufreq-dt, use dev_pm_opp_find_freq_ceil_indexed() with clock index
> 0 to find the target OPP, and pass the selected OPP to
> dev_pm_opp_set_opp(). Both APIs can be used for single-clock and
> multi-clock OPP tables, so cpufreq-dt uses the same transition path for
> both cases.
> 
> Additionally, the CPUFreq frequency table initialization and Energy
> Model lookup paths are updated to use
> dev_pm_opp_find_freq_ceil_indexed() with clock index 0. This allows
> these paths to work with multi-clock OPP tables while keeping the
> existing semantics of the non-indexed lookup APIs unchanged.
> 
> Finally, the initial current OPP detection is updated to use the first
> clock for multi-clock tables. This ensures that the OPP core correctly
> identifies the initial operating point and maintains the proper voltage
> and clock transition order.
> 
> The single-clock and multi-clock tests pass based on cpufreq-dt:
>   - Amlogic C3 (1 cluster, 1 clock)
>   - Amlogic A9 (2 clusters, 2 clocks)
> 
> The corresponding test patches are available here [1].

The series looks fine to me. Will apply this after merge window
closes.

-- 
viresh
