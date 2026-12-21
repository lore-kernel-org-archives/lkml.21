Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861149;
	b=iAQQenwP9nwSh0+n/sx2S6No77XXexBrBw0sE9/9Z5ANK69kMfkAYWxcXinp4Fnx52gj
	 WU0KMHQW+pkMZhA3//qbX+4hMc89BBKhA8TLjsA+adiHVBfHEq9HyNnL7WpcP7FyLvawU
	 U+nh4AJQmLN+il93Ttcu2Z7mj+oCRecnsfzjzopk5A1hBLQpeCIg2NRVU3imRRUizoaPX
	 XlEjNYccXh9owvr7/lJuPpNq78jzq5t/UGrobhwAIJYnSTfronNQ6iXLX8D8jKiHxptiC
	 oz64TP+f1Mbyy4rDhuRR46qoyDMBvpUX99a9inh4qW+urqQ8nwtD3Ci1UyPZDWQHr9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
	b=hsNFQTOUXMdnagFLBVSacobqL3aNqvZ/SY25VSeA2wqIIiImudEmmC4kcP/e46QM1DrH
	 D9i7moUtz7hdp6SAKQGxjBAQWvuiRsS978kaHsXKW5xzdqBUqH1oyj572pUUo3pfghCyE
	 0Q1c9sfg0UBF+xr5pauAA3sGQqDRN70d+Et5X9bcbSpcevrorR1cnb+De6jtxvHaTvh2H
	 aHk2MFYdMa3yQIbaaPN6/Q+D5U3NxA+j1ugaPYqVEsRUy0/fQZwY0U7O2MsXi/mmECwaB
	 34QdDH0LHq6UbCH1Zo6q1TE3OEnxXu76COlUcFZIUr034YhDij7VnlpsFB4nt0lZltg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFBD606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFBD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8f515db4bso10733167b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861148; cv=none;
        d=google.com; s=arc-20260327;
        b=COWskhsRb91zQqi/oYnrdEnmSSH3FM8xEf7kV/pc5NSXcUUWZ1KPegvL3cHM6aYkwe
         c/pr60jTbQ+h0SMOpzVYc3vMpfZhScl6p1YRyaj444rYmspTzAL9y2lHFdsKYJZElE5A
         2NsIPx9cUe4e0O9PtaRIuBq0p8WZRg7dP2HHuz7NGxid3L67PwBt81VrMGB071FEKazH
         EgIPAU3U0a6Ky3V0m8rlZc/Je0hBDdhTIWhBc3pIVQ4Xp2HFQFgnJfc4GxBUIB2G30YW
         u01epfWsrIcs0q9WSwKn+6WLzj+e5OrGesbA43ROZIinAs7W60aU+p9UPHu+nkkvQxQI
         8zZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        fh=entUXQHxCe62IXXICTK/TIBZqqKmN84tO1YjRF8VM/k=;
        b=rj/XI3tuie1AelgRV4nZ7//MqWDG+GrD8tb3kN5GVqoter8Vq/YDL0V8rucC7kHDuv
         8neuTOGDyx1gLBNn1S4xAsAKb3iqc3ziRdrnPVLhe77neUMKMlorjVSXtr8hUxh+eVKb
         I8r+xog332+wMIEg0XAlzwfUE+JwETZ9dKMph08ssCve4jZ10z8/Sevlz5u9n7FJ1WwG
         Y1v+DhtAETnRMAUw9klr5I2qrhNgDQZinqXI4/3bEEIrRFd63GIBm3olo/uLK8rhvxuc
         bVsq6s7wFOBqmBGrbUJwVgBuMAZKbNccaJ1U7+qY1ogGBba5khvhRsvzmmldcmATOwzm
         H0/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861148; x=1798465948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=wrJ0We9qwbtumqFWjiEk9uKnYacvmmoZiexb3Gak7wJEOqGoJuKIZrPgLVGqBlwI26
         mC6TwRY4MyJpbAX0WOs5a/idz81lSo0TT5Ywk52TVaUFjS/1b4ZPqJCuZ9PZoKTGOA7U
         mlMldps1q/B2Z6OqfWuC+ot+tD/SFQgx+DgVMoZ5xaL7n22XvOMPQM7FkMw4ljKGbh5D
         IZdAEAO5eyK1bvthYUc13/5Hn74XbKGM9K7SgJhS6+h+W7ncr/tU9aETN6MOb7Q7d6Yk
         lcdVD6wzYQCQbR0MV1By9KI6Jq9KoEcjiump3MfQmMFjuGcLeHLepWDe0qUr7LgzIryq
         soLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861148; x=1798465948;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=SCA9Iu+yhrNFGGX/pWFekYrgD4q5IxOP7t/A2Skst0GvRsKFN2NdXogkLjYMxQm5fY
         FpQTehSd77xuL+yRDgOjk4zpHULmEbCfvN2kzpYArHH8BIuPdHT3as1/BQP04uwc5ZwC
         QTFv6RhVd5wQZRf48me4cw6RsSrSXXhF3N9yBss1PIBWlO18gp4Pk/5OuKeqLiqOgHs5
         jMnYsbELN/fgMJ+30LesPJhnEr+PwwZHRuCCMQVppgnphGyVJzGjpvR397yqKSJ2V5Q+
         V3bdNY4KlPiy/yx3qyDrmS4E8C0zFwRv4tGS5A+txd5Oj7H7YrHcXy5lWSFw6OnPC+oD
         DeJw==
X-Forwarded-Encrypted: i=1; AL+hErFvHps6yXczhhcxeaW3KZESRmY7ic5S/g+9Zde7ogoEAzWLUxnbtjI+j+qLqwQVewunne54ad0C4Cqm+iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRxOo5xT+Dm0SH04nca9Hn+XIvR5Dj3ejSEvvdJRP7tX+QIL6
	bWiLBEsoLFO2fMgugPi9N7sJ8o8kgU/cD3ZHPGwYFVm/sI95GXuUjAROcRHRqiCo0H1j8PbD7TX
	VC4J8aTXt3k9hIobweyczytcUkOdmU/I=
X-Gm-Gg: AZFdTZfSFIQuGQN+Fhq951LQiW6TdUZz5IwVAZNv9cE3Sp+MQPW3MeG+78sN2DxQThY
	BoCbAuA0Ruz1rWZ+SVqrUbxcuWQ8CSP0eAQvCjugwnbUnU7XGCYMOfecpQLK4ja0Bd+EpHcmpY/
	ZhWs0tgrs1iJAp8siTdl1lTR7H8xqO2Q/v/aibFfc39xRFcb1LGA9jv+OoHVXEIf7CkowegujhF
	RlWAqfDTvEbfH/aK8MODWBdKerBVj7CFQYT73pG8305onKa8aJSIHvvHEh9tIdZV3x51LFgAZom
	jhe3e+VVO8KhMZSohuohk422vewkBpGcaLSVfEzFsK2ItSWW8+VrSTgHnIe3tuozljkABQU+jtu
	yLkmnEUPbdG/74I+u0SSHME3m2rYS9LDy0gda7iFWfJDrvEOM2jObKbveSppUHCm/enJQDZuqz3
	VmEliVP/66SAcBrSw6opdpIuy3TivC7iij0T/gxCZIyMDMZrp0a8S4lVXNb/dSurICigQl2xna
X-Received: by 2002:a05:690c:30a:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b90d6f7ce8mr2838557b3.100.1797861147351; Mon, 21 Dec 2026
 05:52:27 -0800 (PST)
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
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
In-Reply-To: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 14:52:16 +0100
X-Gm-Features: Aa3M54oSNtvlnQo683I2HbcbQXHe654dO8a_Sn67ZRFo7FFEWY1cWAGXznYTgII
Message-ID: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> > >
> > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > >
> > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > domain performance states for CPU frequency scaling.
> > > >
> > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > for SoC-specific OPP selection and array power mux control.
> > > >
> > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > Dybcio.
> > > >
> > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > >
> > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > ---
> > >
> > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > that?
> >
> > Hi, I saw the series, it should be possible to use that as a base
> > instead, but it's going to need to wait until after Christmas.
> > I am worried that it's going to stall again as it's quite a huge patch series.
>
> I need to take a look at your patches too. Maybe it would be easier to
> land yours first.

Julius found a decent number of missing things that he fixed, I
planned to send it as v2, but then your series was sent, so I paused
that.
The tree that includes these latest patches is here if you are interested:
https://github.com/robimarko/linux/tree/qualcommax-next-20261211

It also contains IPQ6018, which was planned to be sent after IPQ8074
CPR laid the foundation.

Regards,
Robert

>
> >
> > Regards,
> > Robert
> > >
> > > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> > >
> > > Konrad
>
> --
> With best wishes
> Dmitry
