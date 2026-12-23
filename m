Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064849;
	b=xA3pntOtYqVZbj2Gbi6JOwesar13mZV3A4doe5bfKCcSvmLhGcuuMrsXUNY6Igq1ajNu
	 bzHH0qlVUHm6XvqujujaYI4yDwCmDOmmVqG9NOrBJCaP5GsMd/Rz9lq/f+P56BqVoZGm0
	 dYRB96/qOSqFORmF8crQSwOGOy+h6Dd2h465Fg6rTSZrc16bso3F6kXSn1QDpmh0wiJ8+
	 AIpxzDY9EjAdGvlKBc6iA5WsWBUqFYUorCDp/zcOaY3XvIrxTO7ZYVaLQMlN7YWbBP2zZ
	 h4SCar/nIGFaWkfSkR02HzGFmmXm8GK1QyiYbAGERF5F2FPp4nKTrRlqfCjdRUr01Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
	b=0qyyi2opgLCbpkcdiHdyXX8jAg3X7pVJEdenfBt/qI15nsRiyGjoNiZtNpMO/4E0r3TI
	 j1o1vGWlhMvyt7LVgZ7cbIiNBHoLqUaMVaeI+CyCDm2bXwPgM4RGOP5BZFPk6U+VyaUZh
	 W8+uhutSg68FoeUJ59/FObJXVI3eAX55Bw+Z+s9UJ5xy0ttkzEPgKhGaYghpLbrbvRmZU
	 j5QRFbTXqOrUUdShM8qY58NrTYYbnZVCyozMdXxYsSxSOZXeS3kIxYhXb+/HJ8+BQWqx8
	 jzP+Otu+roNR2BlP7l5f6aGKWvadcGrqZPT9BJp4ePFF2WyI6upGCdVj1drxZCxQSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFHK3l11;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82701606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFHK3l11
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLQBo3405057
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ARU2hO/Afj6E10RsHnUIitoy
	ZZ7PtyCVZ44T+vA+sCo=; b=nCHISmYIKp2i73S0BqA1tzw7C6JHC6muu5lEbM27
	DEO9l6SxYu0v84sTyh0Ki599d9297WrDZ8KZvR+Ap1ylCILy13/8iWqEx/xhuOPc
	YASet4/wRSUj0F+IoxRod3mgIDzmKzSVwY6seZC/IRzrE4kPyunxBPpvvHFSXifE
	cCieDp4I86c96FwpsGr6rXAzreSsMVWBFKitBeCV8heHMttNfYzN/tjqGjcaNN8r
	Y3bcz3vCPjgM8heq4kJup4JvVVukgjRjxko6FNk2FYO98jDdT7LrPlPk6ZwhaRNO
	4UZAA2PpefOG02ZNs4yN42PTFvax6HjbzSim7XOAcF4Y7Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamre1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so7154942eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064846; x=1798669646; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=AFHK3l11CVgidC4di9+Pmf87O8VpYCp+Zt1XDqpLVD7HaoqzGmDMesEi8zAjwBmkny
         W5ZOFWtE50bzMreTK66h8c+JUml4jTrWEwtn1BMavrN9fb3Zi9zoGYwSENxK8IVBAima
         izriuEBe/jb2Fu5j0egXq+/LduVEtVrZLl4gD5spXuEvO+bpqo9nkdIJ/lOjNYtsLMjc
         8cNpufdXV91La8dCDuYiaPfAx3ZV29kX2LbT4K34HJo5uNVmbTIGpRQgTBdJTkCC5FRz
         zQV1cJdIBRUNMFXEgM79hquuCw6JCWb8E14+ORruAZqbLaj01cF0iDQljXev/LpYGp+O
         a67g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064846; x=1798669646;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=1Asw3MohdMcMXWcyHhtv7F2oUDATo+ZSt4wq0enQXM5mkhdztDjRMUL6kHaq5/gMsi
         Q5unngcWgNd7hoCOo8C2Jm5b5ngZSDIFbAvZVLzX1nDbR/FgebcX8WJ+N7qtBAv/+CFc
         HgIqhPLCbvou9VxLbFWlpPgUIsnl8JLkr2AJLBjuQ0eue1NmnIfKmHd3evow+drUUX3C
         LY1a+UmUbBLR/7G4vw2OyMZFmrZCrTeKdNUkRm9QEWFmPLG3Yu4GScmvw4SuE+YRKh91
         iWwxuhhjMQjc8NKgmKN7bT+pvYUcdsXudEg+AphBiVdn/K8KVYZMOmf0YSgG8B9EReSv
         8PJQ==
X-Forwarded-Encrypted: i=1; AL+hErHbGOYNwExVerIlib/ZZ5Hl0TJHt0SzsSSM5PlCgSVibQFNotBJKodNZIl7tdnet1y0foYlsubBXtzVzdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0jM3HA/2ZzXB6qgmdGC+TJ8lfZvATkQpZJHCdlQu6zbabpXFm
	MaJE35UqCAcvsnslsyM8LEPg4Ax669b/e+s095RhC6NQqLX13Yg9u39Kmb5SavSpTNcvomGH7us
	1xMg9XJesRkMJ59ZU7eK0zQhXU25zZpN5LTFhaGBVdPwacF2i+xMSWyu2Vx7rJmdmdZ0=
X-Gm-Gg: AZFdTZe+KA7YME5YVdkxlC99KUT20aVa8RtWTfkSqlIfOU8WSmXGIEHM4mphd4mkq8E
	9BN+YQgo4q8BlSVuYrLH98Ofc3dNddJUKcNDoE4nhC5Sapcus3cIVrnjEUosoiWLgGw8fc0zobz
	tQqGXhoYql1XAtRQudJ12ee7QFpAAzvV/HlstazR6tArajFxc0oIjn9/1hKUbYMAJBtZKNPt2AE
	DHzIzRrn93KT+qTfzj1iZhc/RfVSpIz3UKNgdA1c9wt7OZ88SPQursLjrXE4f01Z0mqobcIH1Rz
	09InVUfvZ7M+jOTuoUoL4/7Cg0EVaUl9FkGFFHdYB4JwHBU5NqkAB9Gw1iDy4PRlIPWp24JA/SF
	jjSvrllREP+R9ZBivgufg+9r9ZN8r7P0Sc0R0gV1pbzUUeljeDee9gSmZz55CopWEvlvvGJJqBw
	Sd+yvUvPZpDPHBTjpyZmR9SmCl49HjYbOvDg==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509121eec.25.1798064846429;
        Wed, 23 Dec 2026 14:27:26 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509096eec.25.1798064845876;
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm40648148eec.4.2026.12.23.14.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Date: Wed, 23 Dec 2026 14:27:23 -0800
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
Subject: Re: [PATCH v4 10/18] platform/x86/intel/ifs: Warn if a group test
 fails with CPUs missing
Message-ID: <ayxKy4U2RwSFSs0N@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-11-ehab.ababneh@intel.com>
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
In-Reply-To: <20261216004853.429364-11-ehab.ababneh@intel.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX+ividoqjG/te
 w1JMqGazQjWFf7IseLk9mCa6R6GGxhulPNcp8sdk74PN1n8P/4r+XvYyI6tOGEyOm9QbTxiscoJ
 V6xlwQJdizSPjps93FjaYwfvNHbnP/o=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2c4acf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=0gE5aR6RZITUj4z2RYgA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Oqp34sBgTZ4uqJLCrt4SGIQLZN3hTsjW
X-Proofpoint-ORIG-GUID: Oqp34sBgTZ4uqJLCrt4SGIQLZN3hTsjW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX5N8IJTjwnjL6
 weIyVinNJ5fQ5ciSy2ScxAk2REwe8nz/DeHRuheKA78GeAdz8eYcOmmnZ+oqG+x0mQ3k0WtFdfe
 qmBJkS9Bri6/T4acOy6Br2wL82v9s11MyqNQoHVs1K1yt7n+4yHEiMSD7GZSa2jyUA6EXFlTdMe
 PIfmuKxgR9Nwp54qsoevrGmi7WEOGwPf1rWVKjVYtmxZBa8eKqsKuC1jvT4NUtgAUtW9rFYXGBP
 v0D54VXCbB0JDqBuXMuHKp1MpWVgL+ksI9sCLOkRSHBUuNUHAc4g0macSz4veRRchqJs1UQaSKf
 lZG8uP6//NLl5KRVD8odXqm0Zs4Y6750wN1Hg6iNbOob411i2jSzcixMDgDQsGf3asZ3cFyTUVN
 lKxtQTG+2GTRHKlhTSDCfi0ly7B2bARQcoYyoo0wnQJfL/nvYyndklmFVO4D1/bnb+Luf+rHCpN
 BfltK28V31dCWXt+Rgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230087

On Tue, Dec 15, 2026 at 05:48:45PM -0700, Ehab Ababneh wrote:

[snip]

>  /*
>   * Initiate per core test. It wakes up work queue threads on the target CPU and
>   * its sibling CPU. Once all sibling threads wake up, the scan test gets executed and
> @@ -471,6 +500,11 @@ int do_core_test(int cpu, struct device *dev)
>  	default:
>  		ret = -EINVAL;
>  	}
> +
> +	if (!ret && ifsd->status != SCAN_TEST_PASS && !ifs_group_complete(cpu, ifsd)) {
> +		dev_warn(dev, "CPU %d: test did not pass; not all CPUs sharing the scan engine were found (group %*pbl)\n",
> +			 cpu, cpumask_pr_args(&ifsd->grp_cpumask));
> +	}

Should this warning be restricted to just IFS_TYPE_SAF? Since ARRAY is
documented to be core scoped.

Say ARRAY doesn't pass while the other core of offline? 

Cheers,
Ashok
