Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855143;
	b=G8JF1h1MoqE6Rat2my4rYzHFCl1jPtkS527nc+FV4jwFB0R3em6Jz0FYuha6Fg+AOvJH
	 R1YFaJvR3yi1GmWoib8n38NJuIutIOdCiZSmqjF8ZmtKOqbtvT0oxCOER3spvmW9Xne8k
	 lqhQyfQk5Uj+NHr+0YKnn5U1f5g3Roqd64R6Cajp34RN+ncqeXTqD6GttxkSryQS5iB1e
	 DfDNyuz0ysY91Z7Ez7LrrFbCITBOTK2u7G94tz+rvpE7gB6alMHGlhJYEOwUUsJebrAjj
	 5CNl83yTJrrkeoq8UO3SJerszMRaYjHhsbAscYcGIRrjyKbqth6PKGmju56LCNLcV5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
	b=Za8S1kVXtiLPJD2ZMiCtPCBNfkQhdxGUjD6mSvFJH85yz2QNDgI7LJZED0rf0UxaoHqt
	 RfVIrlLI+TeRbMUhjAF7RAEAT9csjBo4CpPltQ1zK6d/uH8EUogMguj/VRsDoCdyHDFwy
	 wE2PysCrtxA3wAy9yoWhtUqb94i/ITbnRrnhguoeudUMKd2FBAm8XjgH54a56/MagaCF+
	 jAJbqwIADTAn8LppuvhMY4uHU26qK/K01v2PJ8f0Iz14HrKeiYmXoLR4MZSK7dcZEEXsr
	 e92+FvM0cs8+/mHQJCbwZ82s/hXEwkFDAjmlIS/CKI9b2hX0ZpLxelRv4F6dKX0lT/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9293606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9293606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b51871c5c4so431997b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855142; cv=none;
        d=google.com; s=arc-20260327;
        b=RhT3OD7aaFu13NdSgRs4szffn9A5XDH79bzQVgz9yHwBcNOTRDoW5PzKDY69/DysSJ
         eH8cJxy9MWD4wUKVACJMC/pbnPkCeeVtWBwUUHVrwas7uO7y6uAWErmv/8K8tYyYHVJl
         93Tq8vPKKr2C/CBHNCF4l8cMznlkQ8+B5DHwhrfBn98iBm7vJr+4rz+2Im8F0GwlkHx5
         K4IenmYPt8p+QLDtDknO3zgdJMklG5wAhGeSb97SGop4a5M0uqBIWY1t3edkfyORuH3l
         aaxiDr1mFmcRQHOA+sw+eelZj69PxflXRK4hZv6lNb5i1kihmae3Sy3aj8qABVn0liTi
         NW+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        fh=dB6S0HiZk4rV8RiMSzup5Z+XJXbfuzWEdwGhoY7Dx5M=;
        b=EBYcRntji6ghHDB1r/U7OOC7O96ffcyTPLt1dqnqKwJ0FKUXhU6rZcvcRifs/qurj7
         JIWltwGBhM5h9hsBdv6JusbqkQjkT2bwoNAo8+sI+Hqw9WCBsm5xGGIw22Cs1z30NEJi
         2sJZv6UQNfu1vj3WODReIQZq3F+2YVEJBuqd7k3JjEmMvBEaqpIVy3WvRZwlroU9LNs4
         Cq0ZvkKZSkBPLyttGnjFe+2CVfK3g3k/FH+ae1ODR9tCm4gbDRI8JYblSg6lx0XLLg/K
         R9/jdMjD7TLj5SugiBq+fuARbJuJlaurb8L1Yv9Jyvu16J503V87U6xWPL8mDC9bJBcM
         7AUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855142; x=1798459942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=It7DZgxPcoOfpPQ/pN7OJYC1Qnv5QXWKWHy0FI5r03WFWIhMtqHd1kojZMWjTrONBw
         7s8uCIZcRbQwuvkAirHFEuOe/X5gpMMcxDOjDHt6H6HoO9PdbvnhRQLobaXg21WgePdu
         gUh2RJushW5UqxwBxA3uuJLk7poCAcmX1ttMDm6CYftEjdwVkXvcnCF18EXjIiLzHp9o
         EWLv1rVF/okUWvloGiH6L0VuJZx8qFds8TXnPTQIwzCtPEjQZBEudKNhBEV97cruVBe9
         2551r+lIxHnx8y/jkNAs8IRCUu/gdwA8D1T7LwxQk9B+NY0bpznTMOcx8rqT1UhCZtXP
         QFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855142; x=1798459942;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=QXIiX+DsavdtIE77kSr31rsfMorNE9l6HeKrw9OvklWMQE8tTA+p4IaVEIHxC1yb8U
         LEaB69wotM+mw+aCImhpapKeJHBzPJTo2kRkSbn01lOjXd5Sg17ZikkoPLTPo9BIPXjE
         zW8C6xFZJZiyu+6tT8hn4OP79KkwCgC076JmokWTZSnny7MEzp3oNS3K855w5XXFeeb0
         5udlTx4qYxEbgraUNFtq/+Mxu2nCTV8lNEqEi36CUMU76n9E2AfCUITCgxv3kIWzAR0Z
         5jFuHuwlc0tWFlO+GJP7wrO5y2Ef8ToLHksP6NRiMXc4KJyNZPa+m974RGCc+RR2vsKS
         Ux0A==
X-Forwarded-Encrypted: i=1; AL+hErHMn6/CqHg9zFO2MYrSBXUe7RdSCsXK4s/9DaMf3UG7t+c8RkqOHQ+EvmB1Bvu8yXOtyDZ5LXAfjdZpi/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyfHhoRXL0EwwW8kTW0eVD5752EHasJnTA9SeQXsUKik8/fkLe
	1+RZaC/G5jZaK3PruLa2HmCXHf9m2mv81T/IDB3fYzluXwnakcSl6g2zGQ31nHc07pqLVrjGnDR
	TfNJ7de6w+L+yrBfwN9iHAyKEGeJhjco=
X-Gm-Gg: AZFdTZemDRXyi0au4eouS6GwDKcRRe0NElJWaBJr4xsN8Vle9SKe1lrM87drFIIqWlM
	T4KHSvnd00Fdabzo1nP9gX6zPbcbvL+DfKVTFEyqQS8pNBM3nJ3/UswKDKlxXIw1cEBtm4rnUN3
	7KpqMBrUY3fDcKeVXQb4UesAA1n72FRAwQdr1NQnEPnHtncf2LMZJwy84VEy0Tx7+dlfBL2aaF8
	sdG13wn+YRbU4wXYH0tkGVgGJwWJX/Kelh4Wm0GsJZXY6q/lMJ/8sIwIPhIOdUt1TK0IlPCseHg
	Xg9ZfxSXlK6errC8dBPmIsAFBGddUggnDar7k2hn7PngJ9LeDPWB8YKx9WXZBkL7RPvDbAukS80
	JvvaNnecC5umqYvUAIc5pNnXjZzJl+O191DaEt3V2fsuS7XugW5Rd51OnjJo1dQ+X9a/My54fOx
	JmyvuRRGgzQ2HSrmuk9zwiwfgMlUKvVjJmqC+/wTCliUfpOOQ8gnFlvasdJyzkdGszjHEaZ805V
	NJVnven1AaQtJF0oj+kQA==
X-Received: by 2002:a05:690c:6983:b0:8b8:ec8d:67b8 with SMTP id
 00721157ae682-8b8ec8d6922mr20109247b3.6.1797855141866; Mon, 21 Dec 2026
 04:12:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
In-Reply-To: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 13:12:10 +0100
X-Gm-Features: Aa3M54od2th2m2ZroZGurv6d4Eqa7Y4QfkxvztROfwCShR81viE7GSn1-5-HmKc
Message-ID: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/1/26 10:34 PM, Robert Marko wrote:
> > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> >
> > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > calibration fuses, map OPPs to voltage corners, and handle CPR
> > interrupts to adjust the supply voltage. Expose the corners as power
> > domain performance states for CPU frequency scaling.
> >
> > Keep controller and SoC parameters in descriptors, including callbacks
> > for SoC-specific OPP selection and array power mux control.
> >
> > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > Dybcio.
> >
> > [Konrad: rebase, a whole lot of cleanup/fixes]
> > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> >
> > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
>
> Dmitry picked this up in parallel - can you rebase IPQ support atop
> that?

Hi, I saw the series, it should be possible to use that as a base
instead, but it's going to need to wait until after Christmas.
I am worried that it's going to stall again as it's quite a huge patch series.

Regards,
Robert
>
> https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
>
> Konrad
