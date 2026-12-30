Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666936;
	b=SHNfYHph+Qu56v74QcaSNjBmt9j/xvItMqIJQdBmJ8nfQs/3kvPUOTh9WWlqIj8jK67E
	 kWGHdW9lYFltKmw2k2BI6bhBs/qB2SUek3U2vVcRbinUUqfri+S76eCObHvwXdp0rwoXm
	 s1+R/muZr3RjZQ7jtLr6enWe12AQzupqkbP15QgWuQO9NhY2bJQ4DwctTZJrFLRzgxKHG
	 aaAW9/8uSSxBg0YTmOxED2EwnxSIyxva0G2eQ1T81YTeTQ7s7h7bfml79jQEQeo7v+g6w
	 j5MmXXJJDVsWCEWuJ2h25upNb5rPiPCxHwRt/AtsUcAEfvk405s/0HXZAMLsTeabu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
	b=JPkw7T2cHAiFGo8NiQojN8vULKErkMhDtadD72ZSzjbwCtnofX4Pl0SaTT0ITWQXdyx3
	 yBaMPoVlaHB2jG9Svb40AfSZMfOq+6/1jtquyK6B95kfZ/rkhg5dIEtB62sx74rn+/XqI
	 k1GKwzf4fL0cWRJohNYz/mj+LAbPJj+8UX5gFKAn0NhNmJ7hn2dGDCRWGv4YiQ9M5PO31
	 ZX/hWvNnqKyzRyPxGSqno1XkX33ysAutRMjP4CoeWb4bAD+ibF+7eIUylmQZQOYQet4p+
	 oiumjVwItdLFAHdN+7omKaz6LrZSXGqfmq3KX8w7j8a0folfwyKtLNPQzM+YHysSZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF208606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF208606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924bb787515so68321406d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666935; x=1799271735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=nUrDXsYjM+qLDRx2qZJlEFQlI6MH8+72tHrgcb0NO+TqZ3IAwTvFdp0jdjyqTclH2h
         M4e1TghrD2SXZmMd0EmntStejzz29/ggvpoD4rncd9pMdZafs1999valerJAcSt7bCx/
         7kSXCiW96LglLt7d/Xw9bRul+J7DoSZJxwp4VCJ4HTgeDngGtAtiTuI8Keqk7ZlgBj2h
         iEw2qdD+9EZcK1lY4uQZ2rmlKZXOXwbpnFDStlbrRQ4xSGs8awnxKBANQtGxTIP5iVDU
         W1M8QvrqgiqvbXPQZtGLpW/4TYso+7AHeRDG6cSJ2M7bCvVOQU4HCY0o4t+j7TNBL9Fa
         IwDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666935; x=1799271735;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=pkEyvUPajSQpRKK4vL+E8eKWwbLkMYGDdxVSgHFIRn+6hwd50Mbr3OYLvkpS2JsGvL
         VvfY6SQJI56mYas/oWj7MgnQ+RiCUBSaAeJM8Fztdil9bUdhBLFF0VBqu3Imwg1hRms1
         FM9A6v5mnxeXmCxxJYThFEYxIt0C8Cd7NbHHarfp6MYgpf6Gx4aC7C2FD8rbJYEWWUg+
         9LJklPbu0B5DzJgHinyuYuZTlKkzNU7xaTQfeWKhmWlbuOw91UJmCYyD6jxxRqO1t74N
         DDEelov31N8HkC0o3FgZQr9t6XO4IhroDt4NN1gSxH98p7r+y9nRN7EckWEoHoYAtZmq
         84xg==
X-Forwarded-Encrypted: i=1; AL+hErEsZlrIT/gTiL1yf5p6eBf7xDZzn1cgYFOg0fcCq0BZ5/hmDZduOfrsERRS2N7wHttWlauYYneHK8PmiU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ZyN7J/KwelBu/Eup3KHjYJMuec8CpR90TaHMtqgxzkuxwJAN
	VF2qvd6UoLcuHan5zSVB+F9gRvr/45QlfznOjj17EerU3Yru7yQV0XPM
X-Gm-Gg: AZFdTZcOGtTd+pt59njhq8dxl4OxzqaZUIP5gG21viGt4y1KMxedBUFgPghg7StOqdV
	I5QSvpE13XAE+7KSl+VI4jOPVJ8kq/W2NUgCsRGGG6VxxRGjq+xDX2vWdjzFqdkMQD+eGszdfmK
	hUI8dqIYuo9JuKlMSMmgJx7Bmoecb/FbuoBscu1XRgA44OjXEjqVm6mqpeQS/v8piTA1j9lXpXK
	SgQLG83OVfCjJjetNesHNsRxMbjik8LbBWDullbgOpos66cTzHfFIgp1wf0eyu4eB7b9T8R1At+
	qvyxqillIv7b9zjS8VHyF8px+eT7SpGvGpVY3pnZojTtm9x+aoQMaB0yONFwMAhb9WPK7VBSMjG
	rEx2Pzuh+a3heX2uyczHXIbX85QKJoyoeLv5LdB7lHI8YDu/Jw5Ph9Qrsf2oxK1/UErP39JpS4/
	DpMVUhswYHjBtTHAEBTo9QCPUOJSOUMQclvAimw3MvaM1suar5BfSElOSb8QjoN9fl3FJhorpO2
	BM5wqDjNkqjQNDMM681VmsX4cwYi/FzBCpRnHwdwfNL9CqnODp/p3FIvyXehGL9QEIoum0zHAsc
	saq7HSQUdJngVPuRW/q0N8SHihgPcE7AA3KhSBcP4VjdACNOuqlQjeA5llWYIhKl5Ar1bq57Llp
	XdA8Ee7WecCV4jlJ9nljw4xlq3p6S435hQUVGqlOya605WMUBSxKEHwvu0vwwjydQprzZcNM7nc
	+XUPft0UPbuAyuEKMxBRd3kM1S1ny4tb8ZDK+ivLaRu1KZV+ZwFeOBQA==
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr520833436d6.12.1798666934708;
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92685826534sm82692796d6.36.2026.12.30.13.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
Date: Wed, 30 Dec 2026 16:41:42 -0500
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
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
 <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Language: en-US
In-Reply-To: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

A follow-up on my S5 boot freeze, with longer runs. Both kernels are
still 7.3.10 with my other local changes for this phone, and neither has
my send fix.

Restarts that came back:

  only your RPM message RAM patch:         500 of 500
  that patch, your series and my bounce
  buffer patch:                            325 of 325

There were no freezes and no RPM timeouts. The second run was meant to
reach 500 too, but the battery ran low.

An earlier run with only the RPM message RAM patch stopped after 36
restarts, when the phone hung once while shutting down. It reset by
itself and there was nothing in the log. It looks different from the
boot freeze, and I don't know the cause.

So your RPM message RAM patch seems to fix my boot freeze on its own, and
I will probably not need to post my send fix. I also saw no problem with
your series on the RPM channel. Thanks for pointing me to that patch!

Best regards,
Olivier
