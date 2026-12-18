Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587740;
	b=HhH3NWplUdbq7k4P8vzW/qVKXsdpvbru+YA/c6+qKMM9SNs+4AyNax9oVSA9FqKKiiNh
	 ezPCRIV6ZkyMNqZ/bBZ3vvSyZvCRStYfA3N5CwEAHr6R7L+CrBxvqZ5NcAaPtZVZdTCO2
	 iuhLFECMXAzW3rq//efo5Qfhat2qq+m+KUBylCIZlN8w5cVGdqnX56wXzBQZ2T66rsy72
	 yaks9hvk6q4Axek9EyVRNpgmtwciB/yKADpeurztyPmBKQsYyGm5//DXi37cxmdl7i6tK
	 a++aaF8r7ZEdWl4FkZIoK64+lt8dEmYT3616RT+TZZdNhsI+41k6Wgwp1AkpnOFGbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
	b=ygDM7Nye0OESAlS3e3gjmqY6zEfe1HmPkU356b7Y7PGgcfgdeNtMzZ1PR9HLMdgCfkTc
	 lLDAeMJNcOoR5vHUe55XyhYi7HbOlTo5qZT920Gh5wp1aDkRBk74Vn8zljq4k3ZFt6LQO
	 utKx6R7N9elD7aGzK/QWmdreVjIaGsef86yanvgqcZGcEPnLy0pbvf6JoLFUwXdr7YQxz
	 Ync2uAkpi/uNZi1nwL3teLGG2EjPJx4Iyhdp+Mf7BZuZu6tfprzHg5wL0ULdnvc/JFwha
	 rvbQDy/k7BE01ijkzkmWE8j0Ltntw5xGkRO4G58W2KstMBDdaMoseQUOogll2rO9l8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPgpQJBV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrPqAsTP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BAE606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BAE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPgpQJBV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrPqAsTP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCaE480264
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=; b=fPgpQJBVp/K8eGN5
	u7g/vGO9AyaGsd2Geohe1yiKrgZ9JCZJc/oymH1eovpDTgIg589pG3maXYeXNdjg
	NeUy9kt+9SxgWYfJxBtj+HQIsXojTFVtix4ATYbs1iCsJ92UXAsNMxQEWzS/qgSj
	vsUTn5gB6lD+I2rcXuztxHEiUUfoL+/F0aSGVU7BIv7nqi8M/5aGBg0RvfG7L6Hw
	yR8UZ7/fSzZW0udBrgWkAU4Zi4ZuC6TvdWSeoPg7dEigVKdpfBRAGmNFFhEnmjyJ
	7qiKBfl0XywyhnxdN/dYYtBxonUpRrEyuA+i8F4dhlpWE9/7vylPysJbFmuZ65oj
	Sq23hQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2jy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:55:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so369782885a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587738; x=1798192538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
        b=VrPqAsTPGnEwF70fSmRZMT6bjiezz4n5ZsAuzGM5hTMHdTfdW2tBrd6OiAZ3PisjCW
         6/qiMwNTEAsLdd6fGx+LOJ2/7Blaek4W0POCXQcavVpk6rCILlQ9GywnG7v3Efp8xyIG
         ueK7sVzNh/7/TfjM79mUkRlyw3Jz6/xEhp/HPaek7Cwb3Ql8oXZlLTPmDBpW0ozXdy04
         Aj7AfkrQFysep7khBjwpEuLnJz7Z9TUCahunkXhy4pfemGEF2VuPRkCmzoiu20Z9kbsZ
         iWGlfhtfSQ2q03FskaDL3H01g8PnSItb029YHgpvVoEZiEP48Dsx23foDw6ibwEB/aYE
         pjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587738; x=1798192538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
        b=2WJ9p7J6WwUqwMctY3lmz3p+5toN2g6uDReDywkBUo3LRin4P8tsof44Yfq6O9jjs+
         hTbfywWXXqhxupa0+JJxLvSyd6IDEL5XTsM7/Ko10ppDsLRZlqTkYWVi/bd8bAENtGl2
         DELVdxflRy70HN5ERv2EIxg/7N4RKei2E/2FeSxmUc0BgZ1sUITITieY+aS7Tnakw6mT
         gTS4Z9YiYcTRIY2FMAzJKUERt0o0lw0MTYBxI+UouOCz7UkqX1sMWy/B026oqFfTr4P6
         0rUw0IuIdYjOXXTiMnjTtZ6qo01wJspPOjQsEwcbuKQ8sap41YV81P5XcJFEogyZG1wa
         xC2w==
X-Forwarded-Encrypted: i=1; AL+hErFnDQdF5Y5C8fVL3p1ff4qWhYpdE80jw+ppSaXfzlRIX5vtsBqSaxi/NyIluMAWRe+uU7zXfeYcTcSlLm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYupQoPrqXHYid6kroS+HhKv6zUSlu0JTz1sOfhbqSt/bPOBga
	jV+8jbMR4DI4zKjcoYwg3rDY8TrZDScj8dO8C7oLRJmHNFKTuzaHuwqWjnUQ/gUw4Yh5HYsx8HA
	zPsnL6f1TEaKClqaiGl2HsETRvAp6mZLlok+2Ma0/M4Ccohfqb7rtTonG+lbno17TQQs=
X-Gm-Gg: AZFdTZe3gRPGlgSCddJB86mFNPMZjzkwqM/CtmXz54c2b7i0El26QZ1Qw+/IRvOVtNu
	z+rHDz0kwkyYVagskGr441f5HkmB+txXsCaM6SstzXJa618o5RVPQ1tLwgFA9mAepBocm1tnkIP
	icucegj6W1Z89YznKeUnzol8C+f/IP4J3lJSL4DNCAS9Cz61CFVazfTbZ8JJ827I6U7xaOT3tGo
	BYq2fs59KzEED263ApaUVsHCBPJFgGrhS9jtPckgsIzhbzjx5eWoN7/xEBAwcUlWqgTRmrNM/7v
	CGld3FIgR4XzWv9JNv8CzJch2qTcPAmQRPf0mn3f89S7+WyX1skgPbxHbrfWtWmBYGNYTKN2j0u
	ndHK5F0rkPl/4SKq+tLj495T4Sn4fo038kwAU4kZ46N7RPmgI/o3lT7cw5ohgaLTNVTVj9M29no
	XwP9uTE7ueaC7JE19BLDPVTAV2
X-Received: by 2002:a05:620a:3711:b0:949:c60b:7b5a with SMTP id af79cd13be357-9504e682fb0mr339468585a.52.1797587737915;
        Fri, 18 Dec 2026 01:55:37 -0800 (PST)
X-Received: by 2002:a05:620a:3711:b0:949:c60b:7b5a with SMTP id af79cd13be357-9504e682fb0mr339465285a.52.1797587737293;
        Fri, 18 Dec 2026 01:55:37 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3829499a12.34.2026.12.18.01.55.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:55:35 -0800 (PST)
Message-ID: <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:55:33 +0200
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
Subject: Re: [PATCH 1/2] interconnect: core: Add an optional commit callback
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
 <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0T8OuLBbE8z4
 TOm6nxHMRdmeK7aQ3/s3PE3ICsIDQpIsRwlDG3WJkmC8NkfIf4kECyv4X3Uhtl3UC5LvuTNN0DP
 J60yCQb5g6i9W8MIL61cjKJU3w8OMqh4CQwXfc0wRuLkuNZyBZM0rb/Wyo7kMHTGdeK3cT2WMvZ
 RhwZgLcHWjTAeA5Mb+bd7LUnRYL9CVDXBZ3hp1BUHGlzFjJ4LHoOxj/8m4t4TR3fO7dHBIaVxLQ
 hbHIS0RoOhm9QM7+k2ia66mKDaYx1EJreWMIT7nBiA6+quvYSGm+S7eSjtrye9kA46It8y6iZ50
 PumMH1Xjro7TvnLaorC9phJpA1kdcbSgnfsbi2KTGc8ePWKyBIv4o+k9RRk6HuURb6TrkLGUY4x
 MivvPXxRsyLgPxFlBRkCe3J7s4UiA8svSdFkLjTdoDXbmzRl+eGBBddqVtRS4eG5KZtWF2pwXuW
 wp8xwTFSyqKSsmpXQEQ==
X-Proofpoint-ORIG-GUID: OAsi9WdR3QsOUFDt3id5W2muYhkLEf6t
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25031a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tmWNZkHCUQxXw2BDXGoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXz+j4jrYkpIkk
 VkBIUOn7JFhTrat9Z2nC8cN/WV3+gmPYakEU1Q3V0nxdZCE0b1PHC3YQeypcHFUBYm88okQX2z2
 jB+4EvxnhD26VYnSXZTRxaG9Tql9gMg=
X-Proofpoint-GUID: OAsi9WdR3QsOUFDt3id5W2muYhkLEf6t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Hi Atanas,

On 12/15/2026 11:36 AM, Atanas Filipov wrote:
> set() is called with icc_bw_lock held, and icc_bw_lock may be taken
> during memory reclaim. A provider that calls the clk or OPP framework
> from set() creates a circular locking dependency, because these
> frameworks allocate memory under their own locks.
> 
> Add an optional commit() callback. A provider with commit() records
> the new state in set(), and commit() applies it without icc_bw_lock
> held. The core calls commit() from icc_set_bw(), icc_node_add() and
> icc_sync_state() for each provider whose set() succeeded.
> 
> commit() runs under a new icc_commit_lock, so the bandwidth values do
> not change while it runs. The lock is taken only for providers with
> commit(), and paths with such a provider must not be used from memory
> reclaim. If commit() fails, icc_set_bw() restores the previous
> request.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---
>  drivers/interconnect/core.c           | 92 ++++++++++++++++++++++++++-
>  include/linux/interconnect-provider.h |  9 +++
>  2 files changed, 98 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
> index 802f07e806d5..4a88c8c298e2 100644
> --- a/drivers/interconnect/core.c
> +++ b/drivers/interconnect/core.c
> @@ -31,6 +31,7 @@ static int providers_count;
>  static bool synced_state;
>  static DEFINE_MUTEX(icc_lock);
>  static DEFINE_MUTEX(icc_bw_lock);
> +static DEFINE_MUTEX(icc_commit_lock);
>  static struct dentry *icc_debugfs_dir;
>  
>  static void icc_summary_show_one(struct seq_file *s, struct icc_node *n)
> @@ -301,6 +302,26 @@ static int aggregate_requests(struct icc_node *node)
>  	return 0;
>  }
>  
> +static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
> +{
> +	int ret = p->set(src, dst);
> +
> +	if (!ret && p->commit)
> +		p->commit_pending = true;
> +
> +	return ret;
> +}
> +
> +static int icc_provider_commit(struct icc_provider *p)
> +{
> +	if (!p->commit_pending)
> +		return 0;
> +
> +	p->commit_pending = false;
> +
> +	return p->commit(p);
> +}
> +
>  static int apply_constraints(struct icc_path *path)
>  {
>  	struct icc_node *next, *prev = NULL;
> @@ -319,7 +340,7 @@ static int apply_constraints(struct icc_path *path)
>  		}
>  
>  		/* set the constraints */
> -		ret = p->set(prev, next);
> +		ret = icc_provider_set(p, prev, next);
>  		if (ret)
>  			goto out;
>  
> @@ -708,6 +729,32 @@ const char *icc_get_name(struct icc_path *path)
>  }
>  EXPORT_SYMBOL_GPL(icc_get_name);
>  
> +static bool icc_path_has_commit(struct icc_path *path)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < path->num_nodes; i++)
> +		if (path->reqs[i].node->provider->commit)
> +			return true;
> +
> +	return false;
> +}
> +
> +static int icc_path_commit(struct icc_path *path)
> +{
> +	int ret = 0;
> +	size_t i;
> +	int err;
> +
> +	for (i = 0; i < path->num_nodes; i++) {
> +		err = icc_provider_commit(path->reqs[i].node->provider);
> +		if (err && !ret)
> +			ret = err;
> +	}
> +
> +	return ret;
> +}
> +
>  /**
>   * icc_set_bw() - set bandwidth constraints on an interconnect path
>   * @path: interconnect path
> @@ -718,6 +765,7 @@ EXPORT_SYMBOL_GPL(icc_get_name);
>   * in terms of bandwidth for a previously requested path between two endpoints.
>   * The requests are aggregated and each node is updated accordingly. The entire
>   * path is locked by a mutex to ensure that the set() is completed.
> + * commit() is called after set() under a separate mutex, without this mutex held.
>   * The @path can be NULL when the "interconnects" DT properties is missing,
>   * which will mean that no constraints will be set.
>   *
> @@ -727,6 +775,7 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  {
>  	struct icc_node *node;
>  	u32 old_avg, old_peak;
> +	bool commit;
>  	size_t i;
>  	int ret;
>  
> @@ -736,6 +785,10 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  	if (WARN_ON(IS_ERR(path) || !path->num_nodes))
>  		return -EINVAL;
>  
> +	commit = icc_path_has_commit(path);
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
> +
>  	mutex_lock(&icc_bw_lock);
>  
>  	old_avg = path->reqs[0].avg_bw;
> @@ -755,6 +808,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  	}
>  
>  	ret = apply_constraints(path);
> +	if (!ret && commit) {
> +		mutex_unlock(&icc_bw_lock);
> +		ret = icc_path_commit(path);
> +		mutex_lock(&icc_bw_lock);

Personally i really do not like this kind of locking scheme. I think proper way is to 
have apply_commit function to be called outside the locking section. And as i can
see there is already such call. Can we get explanation why we are doing it twice i 
am little bit confused :/

Maybe i need to get more info why only set_bw lock is in the fs_reclaim 
lockdep.

Just proposing. The your first your proposal to have worqueue
for calling set rate maybe make sense. We can just expose one sync callback to 
the nodes which requiring syncing. So that will limit
to just call sync on the nodes if needed, the call will be outside of the
locking section.


> +	}
>  	if (ret) {
>  		pr_debug("interconnect: error applying constraints (%d)\n",
>  			 ret);
> @@ -770,6 +828,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  
>  	mutex_unlock(&icc_bw_lock);
>  
> +	if (commit) {
> +		icc_path_commit(path);
> +		mutex_unlock(&icc_commit_lock);
> +	}
> +
>  	trace_icc_set_bw_end(path, ret);
>  
>  	return ret;
> @@ -1100,10 +1163,14 @@ EXPORT_SYMBOL_GPL(icc_link_create);
>   */
>  void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>  {
> +	bool commit = provider->commit;
> +
>  	if (WARN_ON(node->provider))
>  		return;
>  
>  	mutex_lock(&icc_lock);
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
>  	mutex_lock(&icc_bw_lock);
>  
>  	node->provider = provider;
> @@ -1127,13 +1194,21 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>  			provider->aggregate(node, 0, node->init_avg, node->init_peak,
>  					    &node->avg_bw, &node->peak_bw);
>  		if (provider->set)
> -			provider->set(node, node);
> +			icc_provider_set(provider, node, node);
> +	}
> +
> +	if (commit) {
> +		mutex_unlock(&icc_bw_lock);
> +		icc_provider_commit(provider);

Already to complicated :/. I now we need to set some bw when new node is added but
i was with impression that we will limit the commit only in set_bw :/

~Gjorgji

> +		mutex_lock(&icc_bw_lock);
>  	}
>  
>  	node->avg_bw = 0;
>  	node->peak_bw = 0;
>  
>  	mutex_unlock(&icc_bw_lock);
> +	if (commit)
> +		mutex_unlock(&icc_commit_lock);
>  	mutex_unlock(&icc_lock);
>  }
>  EXPORT_SYMBOL_GPL(icc_node_add);
> @@ -1250,6 +1325,7 @@ static int of_count_icc_providers(struct device_node *np)
>  void icc_sync_state(struct device *dev)
>  {
>  	struct icc_provider *p;
> +	bool commit = false;
>  	struct icc_node *n;
>  	static int count;
>  
> @@ -1259,6 +1335,11 @@ void icc_sync_state(struct device *dev)
>  		return;
>  
>  	mutex_lock(&icc_lock);
> +	list_for_each_entry(p, &icc_providers, provider_list)
> +		if (p->commit)
> +			commit = true;
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
>  	mutex_lock(&icc_bw_lock);
>  	synced_state = true;
>  	list_for_each_entry(p, &icc_providers, provider_list) {
> @@ -1268,11 +1349,16 @@ void icc_sync_state(struct device *dev)
>  				n->init_avg = 0;
>  				n->init_peak = 0;
>  				aggregate_requests(n);
> -				p->set(n, n);
> +				icc_provider_set(p, n, n);
>  			}
>  		}
>  	}
>  	mutex_unlock(&icc_bw_lock);
> +	if (commit) {
> +		list_for_each_entry(p, &icc_providers, provider_list)
> +			icc_provider_commit(p);
> +		mutex_unlock(&icc_commit_lock);
> +	}
>  	mutex_unlock(&icc_lock);
>  }
>  EXPORT_SYMBOL_GPL(icc_sync_state);
> diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
> index 8a2f652a05ff..c8034cfc1abb 100644
> --- a/include/linux/interconnect-provider.h
> +++ b/include/linux/interconnect-provider.h
> @@ -46,6 +46,12 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>   * @provider_list: list of the registered interconnect providers
>   * @nodes: internal list of the interconnect provider nodes
>   * @set: pointer to device specific set operation function
> + * @commit: pointer to device specific function that applies the state recorded by @set, called
> + *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
> + *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
> + *	    interconnect lock held. It must not take device_lock(), must not vote on paths with a
> + *	    provider that has @commit, and must not be used on paths that are used from memory
> + *	    reclaim
>   * @aggregate: pointer to device specific aggregate operation function
>   * @pre_aggregate: pointer to device specific function that is called
>   *		   before the aggregation begins (optional)
> @@ -55,12 +61,14 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>   * @dev: the device this interconnect provider belongs to
>   * @users: count of active users
>   * @inter_set: whether inter-provider pairs will be configured with @set
> + * @commit_pending: internal flag, the provider has state that @commit has not applied yet
>   * @data: pointer to private data
>   */
>  struct icc_provider {
>  	struct list_head	provider_list;
>  	struct list_head	nodes;
>  	int (*set)(struct icc_node *src, struct icc_node *dst);
> +	int (*commit)(struct icc_provider *provider);
>  	int (*aggregate)(struct icc_node *node, u32 tag, u32 avg_bw,
>  			 u32 peak_bw, u32 *agg_avg, u32 *agg_peak);
>  	void (*pre_aggregate)(struct icc_node *node);
> @@ -71,6 +79,7 @@ struct icc_provider {
>  	struct device		*dev;
>  	int			users;
>  	bool			inter_set;
> +	bool			commit_pending;
>  	void			*data;
>  };
>  

