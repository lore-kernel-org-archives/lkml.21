Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348311;
	b=V4nIq67z86NThr2RnBh84RZx0J6okbxngNtjUrS5PXgWiGK6x4Q3odYSjhy+MwzdpleG
	 i58+lMbyLQ1ZrE6k21M3wHnvnQYLzr7KJC/FgQJjk5O1eUzYFHKY7Dgea6ulZmBi3tGa3
	 5R4plkMt0Mb/XIm3U+k6r9J1Rvd0Q9wdi0aL+3y/OUl8r76oiNWIyupTz2OHooZIl3ZEI
	 Lfc/SayFYjj+6Yh+7E42S6EtADSOjIqw2+ANBAm4JURy8RKnssIbnf6bl23ndJ4j6V7uC
	 YtibSaDjvsWjoCSJVh9lFULY5g7sFuvo7a5eecmSFZ/AIv9q28D1E+WPJ9ZgO9xvJIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
	b=dQ6REDM0yHVmnWZaNG6SwkvcNyfxDTPS8ETYROZpcFBC49+LXwCtxdk/zv494SnY0Yif
	 +6s9lH3wlkELkCY/Pwg9CVhdvqHSVR9wN/lMoK2n2irkdJ4vqyU6H8Uk+3SyPQqUsCLJ3
	 HGdfoSiM7jkcPo1ZqQVYfl9YN+JKv1wlcZnMc9SiTc/8HfvytBe6JCMVH5bZ3jhfTIB0l
	 N+m61Q1ebOACHBPaX8w8a+eTBga2Xllxv2pmWkn+UIZy0ch6BVKPIujvpZummvnGYlWFO
	 2DOPOZkPy1g+ljMBMRkY50fgspxOGdEZ+DUZnglqFqHHVuG8UpYvpECpxL0Uwq7WT3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2CE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rDK3493746
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=; b=GmnlS2TrCLFpWyfI
	nbM1trbUbKHlconZmttqy1GG3IfBDCpm5BFRnf5PCwUI0jVhd1EZSiAP5eiv3/+M
	aFh4MjQ4vmK0NLFzux6gOk+IkH35j8K0eJmPBTCFG8oXBPtQUtpeon4ixGDs0o6F
	xvIjtY9zZwIP+lOh3LK7BNLBQafUUoSKgOQq055+ycwb2f4M8B4pvgl2c+IThXsf
	e0UDSqVvHX1ipN6VsNxMQ9jZ3yFsayYr+YluROc8Yv4gExhXBGaK4Gzyb2w9A5qB
	FayTSMOg3gNVW+Fbb8xzKrAFZs0gRj3Ek/8rcCH1A1LJkWdqyu7IWP8tey3949ro
	Zlq2KQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab4w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:25:09 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so12296045ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797348309; cv=none;
        d=google.com; s=arc-20260327;
        b=DTuHMDImndDMAWmkAr2g9MU5662bYlMGG5pD2yTROY+LtXbPZs5fBCsMggHY+ZeJun
         WKnmnZEnakArRjachrOeDoV+nnBuJuk2rzZJxTsd0mFqLkTW+njJ95xBaFGoDNtyMawG
         6gwKYn5StCArweK9wcB/ohdP+C4VuPmYlu6LGJzkRs1SJF7EQTuUNlYu8O5BYg4dm+2E
         mvztTDBcJzwo9kKxFFAUCRUB22rcr4S15zVplFSLJHZP7SL1wGrcJ6Z8W6G7mR2AGRKj
         XOAYmJ1xbTkmilwIKricvfm07fCWn4ms+177eDIBjHDm67xyrZkunKJIyWFGk5ks/Dzz
         qP7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        fh=8YkU53g7Jm+Jv36D68ixhMSaX60T/ySN4nTHcytQ9aY=;
        b=pCct0RgtR6wgqh6yyL73eAP+BMMjwOIqdmA6y+ZQsEqgmVpIvPsCgtjDzpJdqt+vtJ
         kB3bqy1njhfgkQkgrIWJmWUrOgnMn3DiKiiHoU+8Cg8hH2Y5fcVWCriitgFJK093pult
         1ITPb3tzxV2Kt5uMmgBiJYotid1wXr65fIt53bTEfQnPyVY6aCH1wL3jlmjN/9jCVmai
         xOnpLwfUhrkNeD5uOpciwnvibIUzp9P3Dc/aon1ilmwGUiYu5Pc5aZplvAiM9+bv5ZVb
         bd+XkoRKCQMwwc7lnJuxuQAnoZHEJohuCZf+uqOm9o+S23CxyhOQlsRTox5WxyJ2zF9R
         xNHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348309; x=1797953109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=cD9dk7ltzlbU99wB49u8PCN0H9OvuQOqhbUcbM4CpJ9O69JmepV0lfbwgAFcKUdO4y
         p+tPC2l3i1W81L96jXEyWLdBktJaqxDqWH3ZdaYNXZR1E/Ryu9KeYqhI6lICM+f+a0Wg
         MrSfue44prhcf6DqHm+S+U+0+Yw0Nc9Ns9SGeM7n1jJyzPDO/zbgOBOet45OH9muRCMh
         aMx2576ttyyTMJDBUKMv0nqS77V1XOsuLS2vyme5QaJ1/WPp6JFnEI2QRueW+/a8QZXW
         ljVHa2ZTUVWzTXm7Tq3dhzXiUd9FWI5kUdjMuEdGno9XBwAZcuhfTThXVBrCjksCBdwE
         NVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348309; x=1797953109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=yoYmB8mhmI9lSLnFWHzJ7/EFx+hiaSUsIAYb5boI2+RQLkchPWw3Wm28etIvk365Ph
         6JKgnXogZ/OaphwtrUsPtWWDd9RxLZa+5cyUxTsmlBLXZOt0r287xrGKHzOmVZLd7Pvb
         VyC45istehipJQnANjCO2OFcVwSfYNH9YvrCOEu9bYSSJ8dl8z8TIsv2f6x9/KWOdg5s
         4uF7tdq1uEIYYPXcdekyEoiLGX/PTvtomEVbNAmeyC0zIRZg9mf5F0UsHvks7Gg+SZLH
         nDODF1RnbhtT+Bu4TrszR/bNqeeQ36cteDuHSKJSB0k/Jz6BSAbRjT5FMvhJAlcQExgm
         4r1g==
X-Forwarded-Encrypted: i=1; AL+hErEnRZtpk33lZe2nwObHkrcVisTVb9IgBo72Cydj4fNcEJ1LLi7Dclk18tJD0dLYaiO4CcLdOnyR1sqnkE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGspwis+LiEjR+nJfiJm/Bd8rsnBQ0YTNM9+yjFSUaHQxVfr0R8
	5rPs5XGPbQ5E0P7vlEK3lcszQrlpdUKCrz1pTdx1YQT0gU5mIwy3M5Dr0Js7EOjb8w4Q2EwNc8S
	P6FnmiZ6dDRj9IMUL0QNwX0GFn0muEptmjb4Ghet8Ml5hxYY2zHqIjuQc8U3kjWphXFKJVYiK+a
	eeespDdwbz7YJczot4ZxF6wVrPXqXpQAZNYp62tvkbBw==
X-Gm-Gg: AZFdTZc7b0tObDx+XhkVNm0IUL496N0u8yR1L3a9/ENUcDR4c0SQ4FQDqZVBxOs0U1u
	8WZ/qeHe8Zt24WzV9J8O0tGuP8Y6qJGiXS+/a0/x5PoUGbjw7kORWko8T1vQzTaxaNtzaQqkMFe
	5qQDwIAXPKoYAm8ZXkLsmCLn+E07+IgUwutCBGUyXKjIjFact+SN7jptfdwNK0EMJ/uCxk
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f504802db1mr29497535ad.31.1797348309042;
        Tue, 15 Dec 2026 07:25:09 -0800 (PST)
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id
 d9443c01a7336-2f504802db1mr29497135ad.31.1797348308404; Tue, 15 Dec 2026
 07:25:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
In-Reply-To: <ax-ygsVKYVAGFGU-@pengutronix.de>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:24:57 +0100
X-Gm-Features: Aa3M54qevu8uVUMgiVpYRuZrQ2YSR9B79SgIBKEux0hvHyCIBkvwWxIos2V4JlY
Message-ID: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5DMXblYjrXpQ
 0VAnmsqzYESnjIhw2Frrv2DjLEmWJvi23v59BCd0rFu84UAANBIE8klb2w+TCpUA4FNipcb5Nyf
 2KQXiU3rK4858IF+t7UAWxT/p1o+7ZM=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215bd5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=5rNmgTNk1nC7loBa7fYA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 09LHFr69Msh9HFM4ID8H7hvDOhQ-NEr1
X-Proofpoint-GUID: 09LHFr69Msh9HFM4ID8H7hvDOhQ-NEr1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXxnGd3rQ2Xxji
 D3rFL6QW0yKjeVZ17L/rk97nff1890AVdUBNLhWf3GlufbO6TUzFRQh3q2aAnoHsoVEIKB5neJg
 D6uTX8fqNAx19/l/G120VadGNZ10LSot2GPx24ug0fMVLToB/q4gKnpOGL3Js18aCgxHUnBJjsM
 WWToLciFVUwkeaSqvW4IgiH4cDjPxp6O6lQQA4bMT3P8ECXw81bokF+Q0+dTjtsd7OoU0Qb/egf
 vcOKgfb1oaHc7kCjcBAdBFuu+XI68kMyWv9EXCzTHOfTnKAhPdiAXTV/34AbQ3INKiGCG53BXDO
 gdJcZywElhpks+lGE8T8V/lOm5LhjOg6oPyCXOH7TEvTdcZt4eDauyUHfPnSualuKapkQMm2NFr
 D/Q2My0qQz5Yn8GVg3K0EXRiKZlb97G1ns1az26pi5MqhyW0WQ72uqSnnRo1UQUYbi/gmCJlgGF
 +SY2hko9pwyFMEnOFug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

On Mon, Dec 14, 2026 at 10:10=E2=80=AFAM Oleksij Rempel <o.rempel@pengutron=
ix.de> wrote:
>
> Hi Greg, Andrew,
>
> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> > On 5 November 2026 18:22:07 GMT, Faruque Ansari
> > <faruque.ansari@oss.qualcomm.com> wrote:
> > >Hi everyone,
> > >
> > >I believe I took into account all the comments and got the different
> > >reviewed-by tags from the different maintainers for the changes touchi=
ng
> > >the files out of the scope of the 'reset' area. Is it possible to cons=
ider
> > >this series for merging ?
> >
> > This series looks sane enough to me. I recommend this for merging too.
> >
> > Let's give akpm a try because he does loads of merging.
>
> could you please merge the PSCRR series through your tree? I wrote it
> originally and asked Faruque to take it over, so neither of us has a
> tree for it.
>
> The series spans several trees, which is why it has not landed in one.

I was expecting this to be routed via Sebastian's tree, any reasons
for not doing that?

Kind regards
Uffe
