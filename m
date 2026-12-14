Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287616;
	b=L3eaJn49iUYdhSorHnCDiA7dKnXA2uyysBLqo/+qPfFc/j5ymzNWQy2wr3RDA2JZjlPg
	 5JYD4c2nUIsZGDKBEIFY8N6wllFtBARh8qbcfthG1pQda0zP/JFpjBqkDMP8Gvgc7K9le
	 s6fumsLD7+PcsteuDtma1beCgdoGsDUV3VSSp7lUISlM/5G56q5oTHOHFdJG2YmtUqUgT
	 enVTlvW8PxwNbVZuqzR87BqlN3DhxEmlt5h/O/4XhR1Qht62IfGn6b9wEMbQVw3zxvetD
	 kJrlhxKUe+VbIYaviWct1qmtNP/OJ4QKMYUorDQnnA38ue+3kKT1IS22PmrbxWe4JQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
	b=MoSjJ1Ih4Jm/J7yTdxPOxgUkaUkJmwW1yD8xOO/thPg5Gjm+4hVNu2mEMY4MR8DcbNGY
	 rgN+AQ/8wUJEDmdFjp4UHzrEYWHwXg+KPkbaOqzVCPdmYmiFWPMihyu4USZT5dai4+PYS
	 LtYAjR0xokivVqZLjgSMcvYSG+HyK+jjqXfEZMQgTf3KvftrzudeY9wU+oWFxE9xQO3lZ
	 1+3ptffLV5slUcLTYZRzTcQlG230qzEKfhVE7aBafpSjROddqBhvjwjAfYCpKrCZF0J60
	 p/7qMI0EZ6LAKbVogvNJNMM62GY/o6Xk5MwnsrluBsBftyzc1gHtessAsKHcO3FeVeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEMrnzZF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eih602VN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9515606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9515606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEMrnzZF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eih602VN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BELCCZL1971003
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=; b=DEMrnzZFL6mQTrSD
	fmAWHSoC/WtI9ey+a//nmeWfKWZgInQODlo5M/hKBLV3zAaEXIIcRY9tBREdc46d
	iyDwQWqG7CFBBr8N3YbVDIQbSkFFwn1mBiMTVcRIV05ywavX8IrblBHhZSGLEG2z
	bsYtxmrWiMz/qrkkBealUBNuvA17+RYhmF8dP+H5qTF9wpJVJE7X6S2GM3iTEO79
	6g0WLDZEtkFw1cBh2PdTq3Zm7FiuSMWKF18iFMdb2WBJgnMcXZT+EQNsn6Q36+Bb
	QoC2+2zFHV7WN3yVPh586XeMuW3BZe1JyRlcOd5mOh2Xz5JtNjx0KYgaUdbBC+sK
	sIGn9A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s88c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:33:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso53008eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287613; x=1797892413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=eih602VNgr57UvmQpAEFLUYPchlacA6/oAQqQMa/f+sdLqD4SXCHSuWM727BX6eRVS
         MflZTp4g6qNxJtwOOOtY1GwzK7tI9AUII1ignJmnKYjm+UpLVT4n1n+0HT2OPffCnOsK
         IghLsOSOrPmfmk/RinTe8Lf/IvmSyMMCPX3VPY8VNRDHtKlIjYwtHa2HTJ2yfsFOyXWX
         TQZnlXu3hkgngCJPv4sbo+aSQV4Fynn8ijwj4HarZK+WX7fZS/+njKAivFvvGnU5Q4iF
         wn8HM5FqMsjBlz9iErB7hS5+d/LQIg9zfUr1CX9xzRJp4KrB3S7a7cMZtVxYQMeNzxEO
         Lj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287613; x=1797892413;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=gpo3fZbXYBpV5k/n0wGfM4ya3KQDt8AAW6lx/+RJytiIPGOCIU58ClukSZ50LFmhyQ
         LYIp0PBfocsfqfRw1S45XFK9Pl3HOqBZ+WjbXQzqZlY8wtwOmihABdY5okCeJ1YBkyhz
         pwOfySnOl/qo4hYgEfRR9nDfNesJ2m3zcoJC4lcISbl1iNkOssUqTEqN8APz1SBhcRXB
         /+A6Qf/EeF9w5kzls/s0a3pND1kLtVRoAmdGVbX4Jc0OeP3jXbsClgQkC+ZUx3ejkd8P
         MNgJ8u4cmkWLa5azFMVzN7lJ+p3zWw7NVNcvAPiHx87W9/vRnghl4T9FeHNxNKx2QNZM
         2ouw==
X-Forwarded-Encrypted: i=1; AL+hErFYxdAezMa0Cb3miK+lMxl1Zf9o0inEnA0n8xBmxrT2XXJyJm1LwrmRA6sctpgniewAv6g4LiBqKnsOyBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jM2BRXMijsQONsz3Qvg7VKLPuY3lJrnRx4O88TL2bRHz1lbo8
	DW1zln06fogJ3VkgWEc96fJBvQZxn07MawRqHfAKqL6uF99t4fVqGfLzjiflgOIZpW2pIXYpCXs
	LkfQw4KRcuAOfSKhZwcRJ8i8/PBGL3QmahUu2Zvw6vHiZnnT8Wdwrg3mltIAmnI/InOc=
X-Gm-Gg: AZFdTZdWZw+swLL/CVVhAjoExrE8Qhgw+llOHxXJjJHpMbiRhw8wsXVL2lya5WEoZc6
	0lpNGoZz3IqfbOcIfePGYAKqpoJcoC8CLI9bUDCwM1yJImwuHBN7BlOMEhdvEXawnpNbHmWYq23
	I8K4BzMefkP7bCToqe4ZgFQET3iyo+Ptv7yDHuPnWzFuxK65ouPYB+Zfog8lkQJ5eBYcgigfgiE
	uRBjAUv3Jvi/gg0J3gYcXArzI3jJhOc7BRxMdOoFrQKzkevp8aNzyhI44/V2UEA78iDT7qS96nq
	yVDgalIBp3kwYEcJFSkap8NFQKvTCm+Hv7FSAgzmI25Av6Ny9d+wNpSLmXplDCfBMeoycOahj6M
	yVteUJLHyMjVyYydr7hPorm46bSOK75gjnLpaMglgnpNuLu/nMmoGTKUkFC7r48WnLQJUDSC5xR
	n3KGSMeSjQGqbsx5baZDrNVIwnKwS4wIGJ7E8fAGo=
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206332eec.10.1797287613121;
        Mon, 14 Dec 2026 14:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206254eec.10.1797287612005;
        Mon, 14 Dec 2026 14:33:32 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm28146683eec.23.2026.12.14.14.33.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:33:31 -0800 (PST)
Message-ID: <e90428f5-88dc-4197-81d5-36f12babaa14@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:33:30 -0800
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
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>,
        Mike Garuccio <mgaruccio@gmail.com>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
 <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX0qnEhKA2eVV/
 MIdKNWc35BfCyMxPHSpkQ9qLWINErfdfIziyeZtJCBNbJpqYAco+tjEzKrh0vt5NHtuUb9KVhXP
 MLb3D/v04TeMiTHnnoKhPpLTW3ZksA0=
X-Proofpoint-GUID: Nty_-DpFfJoxH7IYk0s2la65HgBlZhpt
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b206ebe cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZZZ2gqsw3lMqGHfnVTkA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Nty_-DpFfJoxH7IYk0s2la65HgBlZhpt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfXxEnDQ+JefIxB
 nPDS9FvI+IDMF3LIFGh7ilXBvbxxejO+hGd2cXwPuPcW8AvRMSfywB7sEFcGKdl31r2nRtYZt4D
 FixjOfGbAutIHtU/9Ngd/5N03xLhqt07oB0caYPqOTatpKLvhDg4rZb3ou6x1bUo5A6lkUzf2We
 4vLuEH0tIJGQPdtCw6GWfIHj9zv4eqz2EvMgn68tZQScZvfSW6bQFCvSgWSPFLNbkn5CsMA4D9g
 WCMKrAxDMOTEZqYdPCQOHDSKPr9UXJzCiFiBky/c1cKadoo2ivkySFPEjK/6Tixxl6nIN2NwReQ
 e/AAP/fHTYZK1pX6slwaZaUfqHP18Dw7OmbfBGPvTLeJAFDnnlbo/FStUDmWc2jYCfLV9fwJN/G
 olQ8KvojWKz+QP8CtJrC7QU6SREiOCRsYxRVyWu6D+oWZd0BFIYlSWqeVSBwcud69M4R+GVnATz
 AIg+qAhwYv1s2BPUprw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089

On 12/13/2026 9:20 PM, Baochen Qiang wrote:
> 
> 
> On 10/21/2026 5:35 AM, Birk Skyum wrote:
>> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
>> restart as well as for a start. A restart is not paired with a stop, so
>> each one leaves the count one too high until the driver is restarted.
>> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
>> channel context changes, for example when the AP changes the bandwidth
>> of the link.
>>
>> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
>> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
>> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
>> events as there are started vdevs. With the count too high that never
>> happens, so from then on every station statistics request waits the
>> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
>> and logs "time out while waiting for fw stats done".
>>
>> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
>> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
>> repeat every 3 seconds until the driver is reloaded. While they last,
>> channel switches take minutes to complete, transmits fail in bursts and
>> group rekeys end in a deauthentication.
>>
>> Count only vdev starts, as ath11k does.
>>
>> With this change the Yoga went through the AP's next switch of that
>> link, from channel 128 to channel 36 at 80 MHz, without a single
>> timeout, and the switch completed in under two seconds.
>>
>> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
>>
>> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> 
> there was an upstream report of the same issue and I had suggested the same change. So
> maybe we should add Closes: or Link: for it?
> 
> https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

I've added that info to the 'pending' commit:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=6364a846767668e7ea5a8b121414c788d02550ed

> 
>> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> 
> anyway:
> 
> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> 
>> ---
>>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
>> index 01f8c65..1b46723 100644
>> --- a/drivers/net/wireless/ath/ath12k/mac.c
>> +++ b/drivers/net/wireless/ath/ath12k/mac.c
>> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>>  						   &arvif->reg_tpc_info);
>>  	}
>>  
>> -	ar->num_started_vdevs++;
>> +	if (!restart)
>> +		ar->num_started_vdevs++;
>>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>>  		   ahvif->vif->addr, arvif->vdev_id);
>>  
>> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709
> 

