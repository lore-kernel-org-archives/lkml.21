Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063279;
	b=Arlmgeu8DHncxj2mnQGgmclIpW1fMy82B130NLh/DfDNEmh0/bGtzGNcuxjVTDJgfPs/
	 2cFYZG/6wwsNDgatYY87PjtCZB7GpJHZ66MfpNLp5Q+bPeMWaRbttYp3vJ6ah1KK7pa9W
	 SR2hHDKXnT2sGiCX44Xma2gLItWB0HwJiuA0DzNKyuSXuYEAtgGny9mjisTLFGm87J5H8
	 xeIyWUJfKuFM2J+U9f91kF1ZzUIbZ6PidzOm899AuHXIy4bG3TYVOxEGpSPIooq0MmsYu
	 maDnw6DNMJ83ISJ+XPoQuS5VnnnWIkg6EJvHEwXVae4PRlyLVb78Bcpusl2dJ51Icfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
	b=MfDm75/Kj6QbE/s4NrQ/w+IOP/rDcuD3c3azLbsbOuyAE2PIxX0NKryXA/WLwHHxoY/H
	 D1zv8lhIMTzg7Lxdvrj7sxi2Rrkn5GjF7MdmCjniWa0FdvCZWisgATFg9n8NYSGNtG158
	 b2jRCblPLvqcP5kwpOhfRLQnW3gyGBo7YVwOyqMekd9S2ZAaMZb7dVXvZDNSRzd6+dXOh
	 V47e/1N7k7oaQfMvFktLSV8a/KPh/qvqLJmgnu2XOy+foH8EINsNjDvTcP/VsoW1R3ZxJ
	 H2puY5nmtF28TBG+W3rP7lC3pg0gsB/RT1BbGokLOtz5/UO84PDXMjWu70NU20Gt14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FDB606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FDB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJMJf43164692
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XN+HQO8gAUx15ffyPXMRFRM7
	FJNkYN/BCPa/XWoiewc=; b=kATyysBAgVIuxVfkxYhI5ST5uGOhF4zB4RkHjJq8
	Cx0OFdOmFgqJ00GBDOXkbWt7CYrsEsmcmXOXhDtcjPq/Y+y0L7IL5gYWjNQDeUEQ
	6usFEWy+NwF/HBS2dWd/E4lImUHMEv2hohUAo+aCVrvGIXo5PMFomYC2E876SFxS
	icBZa50DDg04BHDj6mJt6C8jgZ0jpvvJ+6oupQ3DXD68SrST0EcQ0VZTkTxwm7RX
	D9j3zqJ5kjuDnLTsBnf59Ckkg6PEWJcfHCyVjTQAY0PD+tBt9ObnN24rt8tekCAY
	dyviSYTBIXFVXeXuTytmre7zHwsMua2f6l/3MbZRJYnk0g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxa9un-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3082297eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798063277; x=1798668077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=atR2G68vJJUivMQ702pAHPWpM3rD64GvY77OMbb/O7seXLcCgYp9xMjpuxSRy5I2BD
         j4IXmU6kUVUu1Kyab3K2tbr2RIj8ncgo+hQbU0cXhHaNn11oJhlPhNe27hwFH9+YQ/Vv
         l4XL6O5Jsxa6la11xbqsgQTgTEuUgEnbFqp/aYR4HElnaQHSGohnksxQWQPhS+dNlZkf
         0PuT6qPsZd7HpSCwsbui1RcfyDHZMXrjQrjRIFdliRFDkzmjAJBGKuO6h84HoHHD+fLL
         qsCIvZa1D43cbq6V83GLPYaZ3yiOPTwwdKGE1HZWk0PrmEXEAuFpgZmox4vT978zXRQL
         MUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063277; x=1798668077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=MmSmh4ccMnGeHyvjaaHHO/K1OKHWzM78zi/PXmRCf5OOq4a6DfR6Tug7ai9pOjawOB
         MyhNIVAGnlVAThu2E6s5/gZPWoI1le9lpbM0VRFhkTeA3OkWKEtHI4lj/gfI60iePJL5
         obdO/FFtEdY8fEru/3vyMrhDXdsNVy/4DdL5vZ2984MRiM27KMGbZx54011kopUdenY8
         PrqVw41s0prfrsTp9A6U0H8vOtJlcERcOgAd78e5ncASibmVNeslXUc/qLfBaXaeohrG
         qrroK8TlPkW21rpfUtlWinB06KWU30p+0SMhdx3xfcTEGe9lsK/EGf795aKKLB1MGl1F
         u3dA==
X-Forwarded-Encrypted: i=1; AL+hErFnn254o+2UQxPA8mVEfrNRy9ghn/57M7rQNblxxuZ8pU8v+UF3MuFhPZlW+O3IkzR0dkLk1KQ8gAIv6Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9QBT6vtpHjMLoseF6qMzU6TroZI1yzCFPildzWq7GvZeLfT1R
	fKy0QEbfc9y7bVhgBwnqdPGYs0p9M3Q1EJn4M/Q0ErAxBt60v09OK7R/4O32Qk5OiOd0mfazyUK
	mbwcD+gT/3vVOSUJVsWSKC+A4AVm2r3v+3YmQyNunfaXKx/bMIgLkRNwaAn0hnSlkssc=
X-Gm-Gg: AZFdTZeOHoPUvtueg3UxdX7/W07wzu/lskLBdre/tBsZBlx1sGCCJGgs1QktZYYUL3u
	E9/ebBBmOEoyyTcXXq/AjqQliS2h9rW7M3LgqenQUC0GsnYe9kAM0HDloKpPXWQ0h82qY4bO+/V
	O8hX74QnDGbAZxN44wcw9LsGKHs+ly+4JjUzr3X3vDdzwqEtRzz+1UeTpXw+Q9Etpi0x5i2xfP5
	V75q01lpoL3LE1oei6HQrADQORpHdrkynHgXuUhRcbxBojSqgJ40Ri+w4+03KIUIwkBBCQgFjPF
	xbJZUCmAjAFpdTuCt6D1op4GGSsGj8CvBo3p+J8yRYPjUh/YF2CYAt4ptwHT5aI3ttoEy2dcih2
	rlnbDBghTC6bYzliHB6BipbYWcsdMcGxWmDkpNCxs+cCjfLsuOPgaDcsQGUKsbmCDRYa5x7IglX
	MWXhl+B8r1s7gAm0KNn+yeEopaTINbmDBMXg==
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368038eec.0.1798063277089;
        Wed, 23 Dec 2026 14:01:17 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368001eec.0.1798063276581;
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm45419525eec.14.2026.12.23.14.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 14:01:14 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: ilpo.jarvinen@linux.intel.com, hansg@kernel.org, tony.luck@intel.com,
        ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org,
        linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
        bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
        hpa@zytor.com, rostedt@goodmis.org, mhiramat@kernel.org,
        mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
        peterz@infradead.org, sathyanarayanan.kuppuswamy@linux.intel.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v4 09/18] platform/x86/intel/ifs: Select CPUs from
 topology_cluster_cpumask() for simultaneous IFS tests
Message-ID: <ayxEqpjTaTVZEoF3@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-10-ehab.ababneh@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216004853.429364-10-ehab.ababneh@intel.com>
X-Proofpoint-GUID: Gjca6FocETenAxIll3QpMHF1RdFaezrX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfXztRCIjdDs2RQ
 mvy/H4DzPjDEdAmY1zuOISsL6CiXUVd0v0x3bcYJACyhMAT6blS/UcHnn8ll5T9J4dIZLUlu8lq
 k5fpW6pUC93nE9Nd305kfFhW046LTn4=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c44ae cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QyXUC8HyAAAA:8 a=7PH2oCCeVbEOQfVSQVwA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: Gjca6FocETenAxIll3QpMHF1RdFaezrX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfXzQfocF9N+ouP
 T01jqRrERQRw3TrUXKjmof1hV0tVxxL/IVLDRPZ2vSO+4ys0q4x2S5WhY/RpCly8msXtnlkZrLz
 /lEjgtzE4i1Z/+41fXRtyp6VRbR/vlGM0j3IdJ7V4oiFGERoP4y/3mLg+IA6GtZ7Z93rOIvMESQ
 vTf4Myxr+xcNH9L8qQLSxlhQDnQeIXs6hl86cKutH4QnRPm5ahRk7nZvt07i4jNdxCgkOvGHJEu
 gXHK13IZCP3q2KVjflEsKbyTA3g9rcURsg2JAmBarkNwdaGSJhl3znWjHF+53TNbIAKXg4WWEq+
 Lm8pLd36goP0nGR5q0EEacy1PVRmMOB1tl40amKnMpJJYlMb8RKdwu6vnC+y5YNrPjnS1svFmp4
 GV2Ou8V79GZuvp/0jHlHcHKaJHq+VAaBU/FSqOFAbVg8cqosCtJBNPrxwwGHlqcfimNcW/nK7YV
 i4zUXtHDzR7jU/92W6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230085

On Tue, Dec 15, 2026 at 05:48:44PM -0700, Ehab Ababneh wrote:
> From: Jithu Joseph <jithu.joseph@intel.com>

[snip]

> +/*
> + * Run @fn simultaneously on all CPUs that must start the test together with
> + * @cpu: all threads of the cluster if all logical processors must join,
> + * otherwise all threads of the core.
> + */
> +static void ifs_stop_cpus(struct ifs_data *ifsd, int cpu, cpu_stop_fn_t fn, void *data)
> +{
> +	if (ifsd->all_lp_join)
> +		stop_cluster_cpuslocked(cpu, fn, data);
> +	else
> +		stop_core_cpuslocked(cpu, fn, data);
> +}
> +


When all_lp_join is false, should SAF run only on the requested CPU, or
on all its SMU siblings? The mask says one and the dispatch seems do do
something different. 

On systems supporting HT, have you tried disabling HT in BIOS and
running the tests? I suppose it should work.

Also just for sanity, having the sibling offline and running either just
on the primary or the secondary alone should also work?

Cheers,
Ashok
