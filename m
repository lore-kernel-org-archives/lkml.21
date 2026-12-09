Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815188;
	b=cFA3MAzK6CPAQzullhZ/DplUz1CI/GcCWRiLWGQLSEdVusIvJSrS6XGNBqq0PeCtBku/
	 YCk74bw7jT1867ADpD33eFgd2NFwV9p8rbtjxKPrXZdIjG81sodlHyWCekM/GMiq2UNcM
	 LgQV5nfy/BHYxBHWD5zfttzWDm4H8wD5smSPVdb/Q0y7PbRwJ0NouLTXnL+RB5hVSG46N
	 p1C3dzUfw/r0++tZQ50DCQZx8dAI1jeHpySJA8KSa4BmUAYuiPysZVry+pTLVbfxDaA9P
	 yOdAAeeJzY3IcgpFaDrGCABi8OorETaLDnK9azYoSHyNp6afd4dK29xqdb2fDEcpFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=ml/5vuTqwBfOybuQaWxgF501jR/C+59nVL2rHeFzNXUSx+1D5kOWRfbzqjPfDFkqGh0P
	 jC+4q92LIdmScyYWH7SR2RLsJnGlQaGIrlrnwT9ujV/Vx3UrOJWV3B3YiwyoE2r799MBu
	 9QsHHChZqPym0CJ8/OpPoTxeT0HxyzVez27HmIBthGujyy1ZKpG4jb1eMHFDgNZXRBq8b
	 FEW6F7pfS40gQbrwnyWyXps+DnVqYXz6ktKKQadomLihWxe0oSf5fAjyVnEBjOLJ2kTjd
	 w2tTK3mv7HhxEy+QRliTyPgUA6/kMgVKH8fOS6EYBzkfM2ee/xc7SH81Mgyg26ZQZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86198606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86198606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJZP2324518
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh14k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so633215241.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=R+im3OtNfm3f+YvpKtYx2NerpAaBXodd/6EwOlDfOXbVjaOyIQgsyGRFFWgYL78RIz
         3d3HSDy0qz6rMhFpzhM2mH6+TT0KbXQnCbNYZNA1+vsby5VZo5JMIjCPeYh//PIhfDJV
         5rlPGiHrpSalJvXHzRpYj8jCy9xfSR1zyCndabpNa+UktZ0uFNrvG/Q18sPsHklqxYU2
         +0zc925zrgMA+j7ufi+IDSR1uwCEaH+y2eSWwxa1R5JANn6ddFtk0xkY4VMgMLQMcFL1
         VERVRFN2601UhjZOr1nzLYZC95IPFvKOwNkp61Bae6zPjpSrTH/UQO5JW3uTsJWzvrGZ
         qaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=kWmUY5S4dMauV5WNQ4Y50xAnuV1uSGrQqlrFdNz4yOb4QYR7PsZlveGyoBdGM6vlQK
         pkwvFvWqEk6o8bCbx7V9z6j00yQDLaGGbsiG6ezNbuPqxlYD+EBs4G5z+vd8CrMnFPyx
         bMmPuyHIKQjuHViIeEZOBzTU7k29lCOFW+pZfq6f77PA9Rgz7LI7eUznwKt4aGMEViGj
         sIi2lgIpgp2RfelPHTmf4eb99nQ0dAquLBc12FaTiYUxk5f7alyw7UQvNtoYqVeo1I+W
         jt2c2qxs2VYa3ML11JV/Jl8FtPlVC6MweUDSXhhWBCf8zY1t7t/FkPx2rQVYz2CnDY1o
         NrBw==
X-Forwarded-Encrypted: i=1; AL+hErF/DF6tHUw97sPW7yRiL6gim5eASdiriFp7N8lgfs2OedzXWWiwCLcvTkm2KTFaIW2Lm74uInn305X7uAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsPNmlhV24bQG+F/1G329XEhwibbGFdIdPZPNL6u0JUJ+uDwGy
	xiL1jZkEpZlIcHzRpVN/9xGnt91HeWbnyOFUFSSaNehXCt57BSIaSgZlWDlY10vVzoCMYBfDTod
	Lfc4g7xSOTcNTdxBEet+cyebBX6NVO2Wrjbs2whBCifPj06VkfZEPkpGUxq8CtIN8j+A=
X-Gm-Gg: AZFdTZcJ8y+4aMfG6XgOuD7Xj0tW7z7EmIDGAftYfXzEa+7XZb5I5qXfaHYMqD1/CzY
	qyXAEE2sl8cGbfGRnKTAEuDT4lxA6OUCNeVegno/+IbxnwHR+zmmBsrh4TghpVJuwQj6Pvy4caF
	zbIM+/1+ENpfsBXXj6htr7Dk7P7c81mzJsRUBBcosPvwm2sdXrQHEGD/mok/MpQXAojC6ZbNS9l
	9HRoCD8k7fj50GVOJ69JchN/mwuOk3ZtITKH2wceplUzhM6C4Y3o+nWNFLel+I0CA6rRFXXlnjY
	/drCZJ/S+UMoHWlM+yiRUp6hg2DyQcCkQImekykW5nfwuVjFh/vJj6Cbytr/RAUL56mcjbyW2WD
	3bDSGupTy+d8Yg9++xs93GwqB0ZS1aDAJW9rTKfkJCrfne5GkR1TAWeYeC8fp+BtY8XY47Om3AS
	G8fLhSanxpt6GhL2tRRV7XDQRz1KlrPyPyfYyuMZ1lzP1L4rihDe6JH1lJjjzGGQ==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003183137.0.1796815186705;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: OY9Q2n7YK6-9mur3JKng-1fthbpQcm7j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXz6U21gnT5WRV
 bh02bkXK3IkHLasq3FJ34EVVoiJfr5Qp6DGH1v+85ZOv+WSKURzNOQOACDYK9Qg5P+Hc9zEb6jT
 3vryBmAfwoxwCZnn6BevSjkg1h5b5kuClIUwO7LBHeaMZrX925W72BCA49lRB4OJk+MKQZQ5oaH
 vwULH4ujMs6ZxOMdq+4aSaXU173pb/IrwU9BL0ks1LU4ePYKeWQ1ueSD/6nOYQ0aZuLw4oOL6yx
 mXEK7SSqaVFKdIx+8XvPsY29XrF2R/Vq9mKbd9kjyZPqmYq3PZRxZQjrGgllJA7aCvTMFt2gkDp
 Oy/jE3CcomsG+98wWTw/iX+G8wtOIvnVPG2KX3Xu64bVvTX9M+sKCEq7Til5GFS3esJaJG/yaNV
 wNDs5oOZjL1xRg+jRVexwoeh/48vwcUHHz/+kPZnIGUNVjw22lFk97+94hzgw8LFaaBvW0/yhTc
 A8UXJg+rtCzY0U1XgAw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: OY9Q2n7YK6-9mur3JKng-1fthbpQcm7j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX8ckxBfVsiXBH
 WDwFitSDCxcV4SHSbzs1epNCCDQT/20G6jxnJo5bDi0Rh2uYr4SEzGM/h2aDaHgFSYtZsyP9WuX
 4gdiIAvBMRc8MtTaHAx0cmmUHwUOgL8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
