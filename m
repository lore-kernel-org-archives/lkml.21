Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422223;
	b=XJERT8l+9lrtmHoyt95EQ8Zf/wl7O1nTYT/25h8twtQMzP4Bj7He0FheZwOcs5rk+Yff
	 cCj7mCEjbO737rY5HexAmVzK/Ine+vD9wHeIcppK2tk5xMSLW83xdB8oNOqnkqW/8IrT+
	 MOtm2zbsURIptZqdZYULHZgB3ubd1Mi9t5bHe3SnckWj/9GZaJ8FuHv1JTFWDY3C2jlxq
	 xgN+9EcVuckdBRXDoYBTtVE0Ovq+ZhQsCU1qQ043IG16pIoKvHSo3NVJnTk/UmReDuziR
	 mCJUgZplRpupzmUQPU3geeioptpdwo59/je09DNYToLLgk9MDDXj8T6xQGpn1aDZbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
	b=yGI8J2jIvmRwTMzUKdcKLQ+eD5CZ9fowFB+JRTQ6AjjfNyPL+MIQW26zT0dJZi0arARJ
	 NWJVDl4/cGH82CadEQB4V+oCudOlTe0qFsfMR3MewQZTB+4h7l2ynkYyTqbuFwqLOzOuG
	 sdjz9vddt0Y8Ogqxydv6HgEKfFpyI2d5CnlpjnkOQWAYJsE0Z8BNy/+Or1SUx35r3BGhf
	 3TEq6fMU6zMgIaditmax+C9I58aQ/WB2spI1MoWGzFbg+UIw9ab2VDBG109NMpw4QnEeG
	 5qqyd2lxbzVBHCNll3I5GSgRzA85GEy9QNNGGq8GmBy490na2p+8MtHG+N4bdeerJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD77606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD77606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2P41449652
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j1zD4icXl4ZScW561tMJ7fsF
	03LKBkTDUlaGEPrgHOk=; b=EybGNdTIcMaybZNbY+SP1ryb1PnNQ72IAuDKVIKO
	ckIuNyoGwtU2DMoNdVNh0YcpLCqaswdGgI+ejfDHdvW3KMfuzjlRVB518EuL6Ksx
	9trdUMh1K/33GsfVlTaLHPOlBgIFPJnrdZS7rOgfeAauajn39LvGtio9Os+eq312
	xCwikvOX+YIEuPIKEcVG5ZRg12gsCbqgQQ2PO4Ob45I8yEi1s7Pm7ua3gArdQP61
	osL61N8Lu6+6JnUh/o/rlj+1km0J8dis1vtji12imAKOsknes4QkEdT3aMnJsZiT
	drlsx0Os72pVd8rGlnEghh5uXwr9DTj2INxHtv+RdqYY9w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70702-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a4824d836so3685018eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422221; x=1798027021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=QQQT2yWHQDXQ3pRiqnPmn6HyGRmp4+w4C9OG+wLwHV6knFHFMTnzMSJUWSMrMO9bjt
         ljjXCSDkSTZw0YzKWj+D0AZ6RdwMLLsWxbDWYdaP9VpRkK3/rzNK2wrv5YTPPcYwszGc
         6to/+PikqPSJVfYArq4PHc1cd/69E5JfjAyzSBtwUvh8iR6wwF5NsRGCMBa1vt7xHCMM
         ZFBPGU4z4jTeD+Mr8TPJbNhs1GVp3FaQAly7iaN/0TV9vWRFoE6w/XjBduK27GkWFT3k
         xEbjjwUwzjefs4guCOx7Qsoj3jUM02eMOrMKYlK6vecKcVEcBygaVzEupTYqZ8IhCdRK
         eL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422221; x=1798027021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=POUyV7s5ktclBhaPqD2+yMz7pJOgh8WYMasdVEn+Ga5REAZsIPGXuQt8SrVFRkzNaX
         ZT0H5d10G+dqZn9R/LT3EM39Q+ynsOEuX6w1EqF8tFMqLnIYuuXNcRvpy65xFxqaUMZ4
         4hdFxig0NwU+AAC9e5sm1mNdA+LjwwuflY0DJQYJsCkiEVeVMaNtJqJy86SmEMdV2fsN
         mGF1aSvl/NHUexP3410sRfh5fmHQOi2l4Qq3HkkQZCOctjw870a9rQHjjRQGRMR5iwJr
         GIGisECIKohgpntvLNgmWNzRhM8NI8y639+L+PX2er/yOLzMGMJXY30Xqtb0XMuCzvFO
         5ypw==
X-Forwarded-Encrypted: i=1; AL+hErGgMyZFSgrKqarmTJBgEDMPFLSZ3MwxskAFpF+qxVSk18+jq4hn5GuIwXzLo10J9on87a/O2rlW62LuTZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs8jRBjgGcm/584e0/PeHXyN+kPfER+AnWn/CXoGj307PZWv6/
	HOSb7raqJ6Sq9hv0VVzjubdcsQ+GjlnEtGVsZ2WiH3DApl4bC30RC/iViof7wTKZygD2Exg1cky
	y6uxz7Uj3K2cK49xVQD8i3UXkwLH8/lkiTO27JiBG8rn0VR1WkDJU2vSaeBjXllao8gGI3Qx89d
	Q=
X-Gm-Gg: AZFdTZcFRfZxDsucgucscp5j3X14I004op2+AfregDvruUv8jgjouNwWLSX/i7KkI0y
	+6Fa7/JSzlFZbki8ogRDTP8B9KWmKAcYGRXaLvcdwjGWynLy3y6njOQiRtI8IcTc9wvM1Jc0MEH
	IzEZ+BuCnf9UPZeLnNLocZrdgzhL2Oow+JJwFFRToGoAbemMWs7E/pIFAICnaFLU+WYqSyQrVRp
	xrTDPr41SYNTHu92aQjW/KeR3m2+XXKIzGv7gN6PjuKmWWR6S3Nlvo5fZJ/z3q63JhLGLqVqqGW
	SxBAscJbc00Io/6bypRnFw9ScWxFr2qyHVHK2/PfyvJiAxdziTbOr7wJmiXqTQmf4SkL+L8Dv27
	C3J+GgH/IiJVQPIvivHc4Z6f8Cgu7KM9VwDPzknI7BzAy8sC/5zc+2fsXK2kqXz0ix6tcdKYyLH
	fYuxfB3TkK7WDpRN2lk0Xm7MrRtg==
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575898eec.32.1797422221137;
        Wed, 16 Dec 2026 03:57:01 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575869eec.32.1797422220471;
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm1109163eec.2.2026.12.16.03.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:56:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <ayJ8hhKCP9bh-hI5@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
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
In-Reply-To: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX+lXxkf6yxd1M
 BN3P87lyCGDel4E3o+T68RW+WYnB7f0XgJw9lckzgvFbWe9Wpc/qvompmp8xDdxlEGQqxono7tc
 joYQwzAxlPZ9NvS7aHT1SXbmC0YX/6A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9YfQTaPdFs96
 LJihsaAJve34ruVrwEKTO+x2cCwpdIfPADcFl7Vof7QdMz+1X2mSHueWPrxCCzJ7o8nAkuzIWHD
 GR0ZzR0q+ceSiVYfOAALENHUr54v3lFASrCm9yjucWgKhhggJl0eywLTvBbdqWfqHZwC7LRHZGk
 F1mTLEycLepo/tocxlc2RXxjeLQYaN4fENOm02rArrEFWREoVUgXi7VsxsBwsVNcJ1gds0BME3i
 Bb0oMuXPuVwyXKqJrQy6Ii9sAtDTmL4aj9cGP1Q7O5h5dIbSvZGCtJ3MAhD0rqf7R7DB7p029aV
 4kvb6EE8ZlFGiucgBgAFsB/agzISsHdiFBZDADtLfTTXStzJvrwVjdjiF/6WF92zpGE5vMhyX+j
 dIsbwzg33mvmUDdgnFb9ZhhBK7EUN2MQ853uSdGIY6mEvYKIbY4km7AgSyWjC7e4+ciio7h6GG8
 Y889NFE/rxDV5xYK93Q==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227c8e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=yg_oRzpb5iRVfaXmZjEA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: AmwG8wj_lYTEu8Wf5-EOfrfBu17r_Sxv
X-Proofpoint-GUID: AmwG8wj_lYTEu8Wf5-EOfrfBu17r_Sxv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Tue, Dec 15, 2026 at 01:01:12PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle. The driver never programs the pins again, so after an
> > ADSP restart every pin is left in its reset state: an input with a pull
> > down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> > the clock and data pins of both speaker SoundWire buses and drives the
> > SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> > attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers. On runtime resume, compare the configuration
> > registers of the programmed pins with the copy and, if they no longer
> > match, write all saved values back. Write the value registers before
> > the configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch.
> > 
> > The consumers of the pin controller resume it through their device
> > links before they resume themselves, so the pins are restored before
> > the SoundWire controllers restart their links. Pins are not restored if
> > the LPASS is power collapsed while the pin controller is runtime active.
> > 
> > Initialize the lock before enabling runtime PM, since the resume
> > callback now takes it.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface while audio was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> > +{
> > +	unsigned int pin;
> > +	u32 val;
> > +
> > +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> > +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> > +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> > +			return true;
> > +	}
> 
> Hmm, this is a bit of a nuclear option.. But I suppose it should only
> take a couple dozen ns..

It's one read per programmed pin, 10 on the Slim 7x, and it stops at
the first mismatch, so shouldn't be a huge problem.

Shawn
