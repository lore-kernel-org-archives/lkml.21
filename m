Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341646;
	b=0kcmdrvnJCUperE4xAoPW0dULAw9GgthY6qaEWr0cRAwV2jdnrG5jMagFAoY18rU6hID
	 oQPe5rbFx6MuDuMRrYz3KuYi8otcFa/zcMAQosENNwdNpqojV3d7D4AWu+b3XMSpkw8D7
	 1czOOreAtad2bC2hx0N70ij1me8R1kZ6kEOW3KhK9LeJp18fQY2LKFg4KThTbe1cdBj8R
	 yxXJEf5je/w94nvZd4L2Kfv20s//h15TOGD6qej/4YGyZZtziZEz4A5s+MGUnxD3P7vCd
	 BaF33gyWEJkffGDYzh7Om5gnEwCaSpBAzPgG4y55T3CYhjyEBR516q0RUsa8bvEdfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
	b=mFe4ROQft6FAb+FSGt6OWtDcpLv5vqU/gkLnhz0fHH1j2UWfJ10rnJiSgYdYR2R6j+yS
	 GtFiMnnVST6dVVyw7KqYET+xcax/bEDxQw1EDlwxUhYmDtejS2LeQEyfq82F1UZr9oayG
	 cXuOBQ+5jkCP1r4ZHa3iIdheUpTNkUIac9GBpcNO1F5BGiEiC+byJRC7A8ydubSri8iMw
	 qWSyUW5EUxvNKq0nrwZ53XlPC9467Tb2kxMmmPueR1yCK9S44fwEIudWcMzvijW4WESOa
	 bYuqUl6+Q3+A1NLmyiSRtAsZgfd6salPEdJem7UD6mObQDdMvAXNtLepUNBrJY1L5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B534B606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B534B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD19GL3191731
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=FvQLU5naPVDXoHKd
	3OB4IIKTOl1CBZHt7dd+KDA6IfPq1Y/9ru8aUdkSNyAr20om2q8v3ZiOmB9FvxNF
	q3jGIE9rWbKNjGiAAbfQha64e6iT4eW3Zc72w3WBoDzHDlvOtUzvMw+K0rhjnlgw
	JVmrronVhzMvKy2UNL61kJCmWkhQZw45kxnuzOARtIIwPqESiB5QggZhiqAFil+R
	7ajgpYh27iDcodIajl0mlcABUd5N8mpmYfLWM+GW4XgNvOq+5vRFVkqZVScNJrQd
	2iO5lbYFMq8iFp+kaoSHtQMFP7HKJDJDEZRxeCz+ppVjcKDSCFMM/ecuc4Hyvc4o
	T1CrnQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1ksu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so58523137.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341644; x=1797946444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=kF6UC9JZAL7Pc0ZR5mhiurojmEYwWgrHUX5FxeMcKBabBjrA4yAAarYFBDRirDCrZm
         45TddnXBvVL6v6byb0UkhThrWM1TiqwAhHgIFJUWIhE6Qgs2OyP/K1T1sjlrro2Z+ecA
         nttcIRf5lz5GHosRtbCOtFpO95mHEulke3uwofT+Qr0uqfIwzVZTVcofdfGZHUxtg4xx
         6SBn85ad31PTHWTonNoOrcHmn6G9O8uub2eVkea97tzjiNmQlxCQrV6QOB13EqPBy7nI
         xORTElVtZuiSv20NxUe5wMVFZ0tntg7BaPZjGWP6CFteknEZWOsCuV9R9k0WEtCgFXgY
         WFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341644; x=1797946444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=s7Mv+EIKQ1NS28W6S+rOlocPZjzXgA6jzdHVtiTnge51HUEAod3epulG9MePHkMN0p
         Q1XvYwIZkaOjwrS4zp+g2Bg2Tuoc5ZXOgJm+o4cGINupuwHqLQFV5C4uS3fYlW0DC+Eu
         VsT8jy9w6ZpYPxN0/W7fiFoLnGHpRVv3uCcxSWd4AkUgbFg0tHo6O33ucsjOz/insN61
         WhE36n2D5FaD4OmYY+9038AzpjADVDvkUN+mU3oB/atyKyxESz/tFaj3jayGcwEYnbou
         PSEGmUpypLAGctieB/FzGvY6nO8wWDuprYbWFzbYq0u5th185LyDDxzOyEAYB9VtuQMU
         B/SQ==
X-Forwarded-Encrypted: i=1; AL+hErHvLIJcvuL1Tb437MtNoWQiXZ6P1Ocl8WJtJZVYQQQIHlwYldO86xL3HUxrWdhz4HqjVcZ4ihtnWxeeOUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg7ADkR+JumgARKXRGx4DJTI4gL2uv0l/8pUUq3omSop9VivrG
	ukANGd6ItwYTmUfsYvF+4AIMIBTuh1+mWu5omHptld7GESeb/e0bNNTOi2EiUrN4myl5wbe7XG/
	vFQjSDmvqQ9Ek9yeT/JvhJClLz4ujeNdqsxgFJezoEBFWl9tHvneO8RkyrMwtuH92l8Y=
X-Gm-Gg: AZFdTZffHC34UbW+MJ8jtMLHch1l074Uh4ReiXMHPzdnyyFwI8n1xayX4Qp3cBSRHX5
	HZErhcE9jWZuglKAmkcO8slv5joM/MJqzog/AnrQekbJV8IcIgjXCdJlUe94aHJZvbz9yrFvL10
	R73wE03eWNhazTsZCMCVgiSJGkX9rFuBkWrDjlhTRANwI4DEKQ7pbwREm4afEl6SBWdJ+6ewfoT
	tX9+4tpMhuFWHF1nmkkAG25+Ip0yB8H18On6ChFK2xXTVpsrpm/wOPrEDSSSVdNJ2qajhxqbYKq
	zC9lFSypmjN+9PzA/8N5Sfw66GFpzJTmUndwTGJJfrXIsBjv0NSLvjzUf9YE/XLQxHQBD/pV+8Y
	1tNiIAxrmxhY4k93880G/xvWyckZHX3l2EXIqVQvo5mm3Ixs9gQCQoOWQKiLJa8p3kgO8+wiu6i
	mgagbgPMDSpUHFmxe80ibomMo8g1qQHXcCsQeI/D7NiRhEXKmAqsyQTEwaAaQH4fPjB46+tXk2
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645219137.0.1797341643824;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645199137.0.1797341643337;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm86254805e9.10.2026.12.15.05.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, "Software, Inc" <source@mvista.com>,
        Alex Marginean <alexandru.marginean@nxp.com>,
        Andrew Lunn <andrew@lunn.ch>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Breathitt Gray <vilhelm.gray@gmail.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Jan Kotas <jank@cadence.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
        Jason Cooper <jason@lakedaemon.net>,
        Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
        Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
        Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
        linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
        Mathias Nyman <mathias.nyman@linux.intel.com>,
        Michael Walle <michael@walle.cc>, Mika Westerberg <westeri@kernel.org>,
        Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Song Hui <hui.song_1@nxp.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Tue, 15 Dec 2026 14:34:00 +0100
Message-ID: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+PlnpceWA9Kj
 XZQ5sk8UI+NOknwLVrVABeAZs8FhCZRqLjZTV3kTi9/hfV7iIyp8JXuDF5uIBPpA56apYFsRzws
 TNvm98vyLJMsOmRmRR9nJDNlh9TYRdk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2141cd cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VUSkN_GpySbFFxuhOp4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: plvM9XJBVVHh3_nQgDjwq2yeSD9gjbKm
X-Proofpoint-GUID: plvM9XJBVVHh3_nQgDjwq2yeSD9gjbKm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+2yBwTIu+xRj
 EFErbPMtLPyfYPW7w8MZ75rSpU0U9xLn+xhwpxHn+MsvVzWzNlTP6atVsZbfLRwjanYPXNSDc8l
 3XklpMK2N+aYOcLt8X2NOiILjKkqJRIAUU4AyUm9YFK7QW0c0gnTddV27sytF+pwXVHcE8EEdY3
 AHHNUd5awRGX76JWS47jBZGnCmdnMfPZkMRPaHxCeULYJRviFKMCZUgLFhjd60Sh1tC//ApGooi
 vUXPtkYz73+C3hNFfmiHYN/bl297kEj4YkzbsLQg7Uneu5hEY1S3MESCzHoGS07Cbihnm7mPIN5
 qNYjx/8a9gYmyLZb3X7P9M+yg46BQPToUPj0rkkeE+afpsTJt3hhtgnsbPiTC8Stv8LHs4B6OMq
 SKvQTlTm+R3gRUvD2xTKdgjKL7oe2ryegd+1vHLAxSp4dJkdABEUDVrkvbXhDHJPkLG5Vaqgr7O
 NF2oDxYkT02L7tEQjEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053


On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> bank-count validation in davinci, gpio_device refcounting in
> gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> 
> [...]

I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
address remaining clanker comments in a follow-up or just respond to sashiko
emails if they're bogus.

[1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
[2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
[4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
[5/9] gpiolib: Avoid undersized array bitmap in set fastpath
      https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
[8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
[9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
