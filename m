Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000995;
	b=rQ2yp2OlDMHHJ/E8CCbMPAPOL6blai9NMJOQcL7o+IUjg10S5yESOYhW7hjOpJGDfAbS
	 Xy81uYa8oyODi1WnV1S0k2r7GNuguSE0SD7AhpjMetS+xjdHQqDz8TzH9QADpvsZ7rLvL
	 fNrhDLcVL0XNCJNg9I3vFLqAHZaI99TJs2iOx1z795yiTTVoDKT2HDKUQWfpQrvQFuIxK
	 t/hVp5zuxuV3EIyj4Txxd/R/kacCXSHJRdmTOvnDcsTFFIpmj8hbjCXKRDymdw6IX0ue4
	 dLbBUl6zUstG97f7kp8Zvx54SEmQ+j+r9nKI6WNosLkUB2Rne5V0Ckj7638uYCJkiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/OwMDBwQXo28WYFSYHtEXKQYAuM7vVNjBYQifL3Ck5g=;
	b=LSJqnRCGmEulJnwUN/nxjezgeL7CtB8swsjVIyEZpz82lVVb0Rh9FEAvGcawjQjg0w69
	 Y0HnzicB3H3O5qKj/tXAF/uERrUzsphISn+XZ6bQATDcBq7LS87vMzhXtaKXFwEe9HUVs
	 dQNv17GDCfQ9WKAWkbiSFLX/Ek57t1bUvXDzrIeiMrPbxlEfcnz+kIDQVWMf9yDge7oW8
	 zktU8TJsT+3AVeOSY9U0vSH9YzOtnP5EpPj691ly9ImcWJ9Mk95gfIOH3njClqIQPYVw9
	 N16wlJbMQyzlPHk4FejOeEcAMeNQqRX0CbGqupoB9216y5B1qbu7xA/bzGRi3enPVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k4+nr+WJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1F8606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k4+nr+WJ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Lo8769122;
	Wed, 23 Dec 2026 04:42:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/OwMDB
	wQXo28WYFSYHtEXKQYAuM7vVNjBYQifL3Ck5g=; b=k4+nr+WJUXcXoQCPXDj0Z3
	CB1SaVGqGOxGVByH0Q2hahvvmhnGHKo1+L7zxINGV4AC2c/OVQu5oZs39IO+rwec
	5q+ElQOuKQb0xYbMYJFi/6xB7kI4VeoyL780MDhxEDRWUyp+TeEe07HUgZ/QTmq+
	BGJROvVSQFZUSCUYL+yhI1t27eGBex/sq5nbX9PznTsxDioZ5Rh0qZrqaLwn8Res
	ahgBf8Qzpoy+O1y6ieQ9yNXZbSsyxT4JGsTf6m0Jtk3/rtmT2YFEbzYdkVH+Q4nT
	Jq+vsMyhv0wXUzODGQRf+XK3xMsROMqNr4v2Wb6Bu2LnoGCM5Vb0bbbglqw5SxGg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm8vpr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:42:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44GsT1010446;
	Wed, 23 Dec 2026 04:42:42 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvk9fy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:42:41 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4gbFI39780644
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:42:37 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98ABF20043;
	Wed, 23 Dec 2026 04:42:37 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 91CF720040;
	Wed, 23 Dec 2026 04:42:35 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 04:42:35 +0000 (GMT)
Message-ID: <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:12:34 +0530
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
Subject: Re: [PATCH 03/11] powerpc/setup: Remove stale
 ppc_do_canonicalize_irqs
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        Greg KH <gregkh@linuxfoundation.org>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-4-sshegde@linux.ibm.com>
 <aytK7tyzYcude9wa@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <aytK7tyzYcude9wa@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX1rg8knRrnlim
 ij0nB3j/fth95JIwRIu45rp208ta8Nkh4Bc/u4kOe6e8wUkqWsLvWfCVavbUiGzcMSlZkhSJ4Qn
 DbEpBj+HNhd4KbSUUaBhX9Ma6GrarTfUC/sMnLdiibFul+2JsHOqvLzwhQqHC/xneIVN6wJx8tj
 y9pCYm42AYpbOqBckPfRkONk5j0flDEg2UMSVMX9D1cjzhM9jYKqjEpPfSjK8qsVMhkDqbe3Kz/
 fw66EpEevMawlpAQROhHVybqMhiMvWc6HssZkMZh7QZw6lmMhtZ816r4OZw9XD0alzF6ylvDCE9
 rDeR34PlT+f0XSOnSrxasZACWOzjE2CL0aeOUjXjYmvyWJWz6tCLhZ8MKRBnp4ENU6Al6xzjJaE
 W2NzcYKoLa8U+0eMT599N1rVO1bJjOahUqx2xBpHRyTM2lzgWNpzsEsX/joBLJsA+dd0VAEa1lY
 nXFVhH9a3Se+ILsbkAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX7s0HCkjwtJi+
 454jPprHnwrAhMAfskcSBoI1JXU+t+pItlBSJOya1KERWhxrUhkO3kQzsfzuD/42TB/Gg17a92D
 V606UPhFjGD+h06lememY7W1wfh5yik=
X-Proofpoint-GUID: j0YXvf_yas4CXkvzQ202ZxwfC4DICjev
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2b5143 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=GDQ3eo4Pcy4QMQ4VCswA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: D-tP5Vyv1_KrhNLvXc1UZcj7Bl2O4b1T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230015

Hi Srikar, thanks for going through the patches.

On 12/23/26 9:45 AM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:18]:
> 
>>   
>> -#ifdef __DO_IRQ_CANON
>> -/* XXX should go elsewhere eventually */
>> -int ppc_do_canonicalize_irqs;
>> -EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
>> -#endif
>> -
> 
> If exported, they can be used by modules outside the kernel tree.
> Now those start failing. Should we deprecate first and remove?
>

AFAIU, there is no stable kernel ABI for out of tree modules.

https://www.kernel.org/doc/html/latest/process/stable-api-nonsense.html
"Kernel interfaces are cleaned up over time. If there is no one using a current interface, it is deleted. This ensures that the kernel remains as small as possible, and that all potential interfaces are tested as well as they can be (unused interfaces are pretty much impossible to test for validity.)"


  
> I am not sure if anyone is using but need verification on whats the removal
> process for exported symbols.
> 

I don't know if there is any standard process.
greg, is there one?

I will add this part explicitly in both cover-letter and changelog of these two patches.
