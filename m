Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326144;
	b=CstKxZSyema9XqoH7JLIcws1QxLr4U9hPyV/HM1D6Vae1xXLxMznKMwrfDzbiSRfxUzk
	 8xKP4/asIcWBHsgfLS7jIjxXKkFiMWLGu9YU/yWSmVaHskI7Hj92wm81xE0FoxyrPW9jV
	 /YwVIe1UjYiVw5HN7gxGrJtGIlO42RXzE5oyLu1WGKdu17PCnS2D/+4XhulkZcvlbtlHE
	 7tgCV+ZLdGpMku2mvjcvYipXAOesNrRDWXquhNJBHlFu+Kg5/91+TK7ozaBvtKzSzSCq8
	 qT6fH5ZJCa70fcHtCOPmxAol9amvs0V0+WEyfFTIyuUvULeSU4wlL0s9WKMY7C9mScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
	b=HY3vS6kqQN4LaUx0kEZqw4CpeFnHOdWK/xtI+E+Gr8RFQX23GxvCy2h5f/9ri6ASBPM7
	 4vFQXlX4W9UiHMQnF7XwQvsFRf/TP90MLo7gAn6Tw/bQQJfWLaOc5orF1CVs9qGCC7fJN
	 zrsqzJTrUKXApuZ6iFcuzlYYqrSGnJ4ayS2yJ5Q5jFhZkIa8qNEigGemUly0ua188LUYj
	 F9y1B4M6ChB+sksvQv4OwLn2mGml+CPCSqT0hRZJ2kRIqFQwATFysGMDXSrb0Btui0Ouz
	 yCs09TNz8cGRNUAG015Hhlc0TpEdlHFP/TqAgZBGWGlAcoW9jr/6dsJElQeQkv03Xag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PL0hA6FE;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7FE606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PL0hA6FE
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so147234eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326143; x=1796930943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
        b=PL0hA6FEmOk7s/fhZRn2Voldi9xJYJB6DQOUHLrGWcJhLGF42M9m7jPGw6dLVatKE3
         37LVavIt7awTA5afapWRPDACf7tGesTzeKA4HJQU2OIlDU5ARG2KrgJHtxAfUsb7W7jQ
         eNgFlwG7Mr5z1DAcaxtn3IAae4oIFtI/V/oLC6zhQB+FnOCpQQwnsbrCggyoFzJZEZvP
         4JDB6m6Uwu87FUKxzXvT23ZWr9FU0gDT+J13NsgZiU0eqddDEjcEOrUwmCDTUOWT1GGm
         /Kj5gccskHLEiqkP3iYJZWZSlwqouIGwcx3fFm7LXYEPUXzSkoyRzRqm85X8xq9ChY5d
         YCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326143; x=1796930943;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
        b=KqAlcxYM2vrbQL2lpElpD+Mah6fvCufBB9uFMnLWFHe9kEUa9zTwQBEr8Gc9wp9vD1
         9+MnXMEshkSl35h9kxw+BzuQI+tMA2yehJ6SQBrCLOEDY/rtjLudZgoIvp4NamohvqT8
         BUxFm/ZyR+a9plpCJytHgqsRR+p3ouXTYYVgSEofsLyYboSdHbHRveOu18Z+QHPSZGNS
         9lfPbgh0WzPrGA3m3rm8VXWJKXzw9f6/u9+3ms9tIC+4Z84MNubP44J6hqy6kQ9WuE/c
         icM2JMKiiJvb5Z2DnFEY0N3u3/HhnJD9NvZacSoQI7lRBR3DryN8qM1iwJHXRAQATx0F
         Ks3w==
X-Forwarded-Encrypted: i=1; AL+hErH1LA0fx9OOa48TZCJWV/FUJPF7oVFiaOjx3uTO0SmW7rUioCSCeHnE13pZU90EdFTcSXcvE9cT0oS6cx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vHx2jOPROpsSinZmMAwUlE/2joYOR+CbIc6wbLxoaHDKHiXH/
	07NPxonh++N2CRaP9yxtgjZ/Q5EPxLzU7CZPihQ8l1k3+yJkPNNL+jW2
X-Gm-Gg: AZFdTZe976amBWST7gHMeS0vQLdpbogOVkpjCN1h7mWFRaItERkO8LZ6Bt39hxwmX9n
	8wnmYQWbVvv7zeOwhPTaPbMWfij7GDO8MYWYTzf/k1ZBO1cfCqKiYIVNMhrCd/kzMCWYCBtdfnf
	9mduIqPDVKwIfJkKxbJB8d9pGadwPo+Arwny7iNU3z5H4uBOrOZ3qbJGwvzOaGISUw/u9o4aHyl
	O+BR41ioqmV0bsTNOq9igKrEzdcKQ3skSbKV8o3iX7PIOCQX9SIo7HDQksz5p/g6aC0h4s/xSDa
	lpOZBjMqPdFVc6JuxIAuDuQzzgoJfoQi3nyGQJYdn+eZli0h8QWx+NJXfRGHOiv7Px9EgWZUu3/
	9nsjSnolfUgMGA99+dZ1Ii/RIsnnqtzltb88p0Oavls5AeUVbeEo5Is/C6Dt1eR4HOm6OoZs8ZE
	cXwQaNysHKOSZAhfTr131O7wq5Fs7GFCruECP/X3oyOo9oagITDGbn0vM249dYRSJzfq3v05MK0
	nfS1OZzm+hDtsEBzLaQVY2w80DuvaA7rBiuzPxuv4m03uM7adlMqV5dKPIP+odJHXD3kBNPgD1C
	pMFNLJABcoBvKEob4ZUk3jhMQDq+fjV9Plr93uHdumY=
X-Received: by 2002:a05:7301:6908:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-38571219f03mr43283459eec.36.1796326142702;
        Thu, 03 Dec 2026 11:29:02 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:8ad4:683b:c66e:1e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90949898eec.0.2026.12.03.11.29.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:29:01 -0800 (PST)
Date: Thu, 03 Dec 2026 16:28:57 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>
CC: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Athira Rajeev <atrajeev@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
 Thomas Gleixner <tglx@linutronix.de>, James Clark <james.clark@linaro.org>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v13_00/19=5D_perf_coverage=3A_A_?=
 =?US-ASCII?Q?harness_for_perf=2C_and_the_fixes_it_found?=
User-Agent: Thunderbird for Android
In-Reply-To: <axHBkx-zqTG3Vccu@google.com>
References: <20261125192312.34134-1-acme@kernel.org> <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com> <awxey0an0NZxalnu@phoenix2> <awyyY4BlXb8lOrWX@google.com> <E26EB089-ECC5-404F-99C7-47A6A60A781C@gmail.com> <axHBkx-zqTG3Vccu@google.com>
Message-ID: <4D914371-C1BF-4930-88E2-A5EDCC44C5C0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 3, 2026 4:22:59 PM GMT-03:00, Namhyung Kim <namhyung@kernel=2E=
org> wrote:
>On Sun, Nov 29, 2026 at 09:45:00PM -0300, Arnaldo Melo wrote:
>> On November 29, 2026 8:16:51 PM GMT-03:00, Namhyung Kim <namhyung@kerne=
l=2Eorg> wrote:
>> >Arnaldo, how do you want to process the series?  I'm not sure if they
>> >are independent or not=2E
>>=20
>> The two series are independent, but I think we should merge the tested =
one first, this series that Athira tested and provided his tested-by tag=2E
>>=20
>> I hope the other one gets tested next, but IIRC there's some Sashiko co=
mments I need to address that I'm waiting a while to respond to=2E
>>=20
>> I have one more than depends on this coverage infrastructure that I'll =
submit after this one is merged=2E
>
>I've applied the series except the patch 2 and 8 to perf-tools-next=2E

Thanks!=20

Any comments on why not to apply those two patches?

>I'll check if the other series still applies cleanly=2E

It should, it's independent of this one=2E Maybe it clashes somehow with o=
ther recent work in perf-tools-next, so better check=2E

- Arnaldo

- Arnaldo 
