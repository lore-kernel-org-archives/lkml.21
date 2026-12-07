Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673409;
	b=XL7LxRpgXOZe9/bY4RXJd+B2wQrDiIOGvXeBywj0i/y6hVq5uqU+OvdWBumzB5Y6Yu7T
	 hJ6lkm23CgsW6Oxi1WsWbTyRug0prP9SthuDtQu0z6QXb5tdplKFGsVfQCzjatKwCzseL
	 CHFn3arNaD9Wo3SpVh36pCYMzT4UBAa6zn+TN7jxZ9YYoYZi8zgQ1XG7oC+B0ELwmcYWS
	 3B69h4XkACsIhQ7voyzRECGc5YZtte6Ej2syAYK8IvnOShkB4qMed4RTI412rvSng6NFv
	 R6A8Kb7WRA5t0oVT0k5TvOPs17WkN+lwJ8Fb2+AwhMTIQEUDC6TC1CSQld6MDSy0GgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
	b=FtcvwaNa4WX9eAxniQ5q09igyiAByDYBrmxylqwzhqDIZwcyldnNQ/yX4ez1VYSHM/dB
	 3CEh9DIk0sxamrBlyt+hOOTejadZYCaNlJPlF9KgcDB6/4n4xYE5JmaRrw6JMLImkFybK
	 esfc5E/OpOYFOYgBaVkh9a7eYt6goLwGTfW6KGC+Yp5fVrVPSgccyNP0bni5XdGJYQsG4
	 VHhQfzfbOESOLCRNDNtsOoTDorn15yMaj152uvwHH6VYvcg6CpcH3/FTuXDrGQaJI8Q1B
	 3tVbFIy0PrER8wUOREMD3GfIcnoI2oIVNtREqMQY85ELOkTsbn3SFpoZK+ouK6xwbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MR/czGpm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3t5Kpk8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EF3606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MR/czGpm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3t5Kpk8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVr274129540
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 19:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=; b=MR/czGpmnbIodBhE
	1MzphznTDLcASlnsA74/9CuEa4eKACdCIYyMpYz79EMU6tIL/ciysmvWCtoVG60p
	gdRBUz87gYyS0sZL/eMijAfwxVMUkHzxWm1nYEJ6XCJ1+j//35gB5D5E8lqbTPAk
	8tlSACRmiS7C3fTc9/XDdvQ5hBX/M9FdV3gmH9Sozbho9R551Uhezrx20CmrDJ3u
	wGf7gQnI26yGm7U6HcuLQjKHSgdiNKNI4yC6KENJaQ855MhxLmoXOqtjuvt3HuqX
	KZKy4m1ExaWxmIHK2Aa1uZR7jWzuBnlZkJe6dQi77HbiUNoIyf7jEDZtxfE4EPt8
	lukiuw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauap72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:56:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so7447108eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673405; x=1797278205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
        b=H3t5Kpk8wRCvcXusZzPTPhwUd77ZX4dGmI3JyiYG5P9rRIEuF1hslEsojalQZW6QNm
         coaT9+ogVNzYd3F7EoZKbDKb7EY0IG+8jWQvNjXnmTsJQljoZVGuQGXmgwcm2YrdSGVe
         8Bob1LXAL3hF/v72hUU8/r4kNaaGcpOCNj+tI2M3d0faPBCb7lxUFIyzSN6NRD7G00rq
         POl8W2nSopAdQsh5VEf63zBpBLmrhqxkJs4z7sRb2r6Uisr8puDquYvetfB4lgxt9ejO
         Y3axbAkZ4kHMnlpmcGZdoo69L1JyePNfvlDPHEkTudK1AA9ulyLvJ/RIhJOTemVU2DMf
         mERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673405; x=1797278205;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrtgXr1KswAdshzQMSSToYbQNsecbzNbZkV8O3c7DuM=;
        b=HQ5Jsvl7PRLzG+s5zaFwFECkzQbVKSIocg+4VkoMeztbi8wUN9e0YIzNCZ8tun2RgP
         uMLGYd9vQa+65BMGZPkJy3J5EJpsxaiOPGhlDG0psApXqCHMZbFc8P2yyxA20i/tufN4
         1nyhSQPckXV4cAmy2kIe1VMDQDuoOuJIFw1hZY9+vZKf3CCp+cZDueuLIVwiy4m2Jcqg
         kD+xmX4mIsNmlrKRt3UzhjAiMmAhp+7BprCI+PbB7h/yYnwLJfkrt8x4gWUbcDVxhWjm
         cVWTB2GIC76C1FFRbE5Trc3QceLO2Bm1ZUkLBUJGcjqU4IPXJIqXntvUrN3JcGY0g3DZ
         6wEQ==
X-Forwarded-Encrypted: i=1; AL+hErEnQ5f/vijFcf7j/QgwziETy034Q4X7heICloAr+OqZMnW5dtk22WaIm17hS6dvNkt1+WIYfXJeZUwrr1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDBB1U9fFHZ+Yqh4Z2qgddY1JFfyqxyA8YD1mzIsvbMTiz3GGf
	effV5bK0aGiu2IYtYCLPB331gd+TOE9WssfVuxsFRLJ2LvKdUEWSFhyRHYtcUm8WUKNEBYHhcYd
	BgCpLavxUPGj0F5I3baLXen/sxQVETv3VO36gmLpTCBzQp4NLO6x1+tUph240WgUkASk=
X-Gm-Gg: AZFdTZc+dX69Zck3wHARaIkS57pYQkF5gtLgLdvZit1GAXMR2GEECiaf3gxG7f4Xhm3
	vPk1jW8FqKx5zbL3D2W52IINgJM1zkzWJICI1gFtDHM+qhKCitRgQM4Q9+zOwaRRTdJZjGT1NCn
	hfREvUknpWaSW6oGPC6rU/r+d2JJL+v6zQ+RQrpVhqQOY6Vh7Fwe9qe+cPJd/RgwdkbD3WZ+gU7
	m0JevdhIIfyy8g5T7crzFC69lOFuPJ42kyea8sQ5hk9EyLrF0vLj76GVbnOvXCe7NXxPlvNWN3d
	JmdKYedUMj7Fh7d37xDFBOAesmn1xuMz5l9aNu1G6kdefGKDQ0cq4VHAf7s1AHPbb6cEqCjmoSx
	5/6sE3MNVj8edsl2UpGq4MKdokv7y1VCB3J8+8VeE/bBxLECYCmyury8tyJrGVfg8KW35531e
X-Received: by 2002:a05:693c:88c5:10b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389aca92073mr371403eec.28.1796673405290;
        Mon, 07 Dec 2026 11:56:45 -0800 (PST)
X-Received: by 2002:a05:693c:88c5:10b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389aca92073mr371365eec.28.1796673404745;
        Mon, 07 Dec 2026 11:56:44 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm67679636eec.7.2026.12.07.11.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:56:44 -0800 (PST)
Date: Mon, 7 Dec 2026 11:56:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "David Matlack" <dmatlack@google.com>
Cc: "Bjorn Helgaas" <helgaas@kernel.org>,
        "Michal Clapinski"
 <mclapinski@google.com>,
        "Bjorn Helgaas" <bhelgaas@google.com>, <linux-pci@vger.kernel.org>,
        "Lukas Wunner" <lukas@wunner.de>, <linux-kernel@vger.kernel.org>,
        "Alistair Francis"
 <alistair@alistair23.me>,
        "Gregory Price" <gourry@gourry.net>,
        "Alexey
 Kardashevskiy" <aik@amd.com>,
        "Thomas Gleixner" <tglx@kernel.org>
Subject: Re: [PATCH v2 0/2] PCI/DOE: Speed up mailbox polling
Message-ID: <20261207115636.00001b5c@oss.qualcomm.com>
In-Reply-To: <DNCCHV7OAU7T.2K5XVKDV74MFN@google.com>
References: <20261103163101.1696520-1-mclapinski@google.com>
	<20261103212714.GA1139635@bhelgaas>
	<DNCCHV7OAU7T.2K5XVKDV74MFN@google.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX6uMWEpNDIhVE
 +D8g8olAuYH0QgAjChAkdD753bpyJXGhU4bV7O1cc7+B+ctDoxUjCEXoH6UbHPFp1M4ZBhnTOPD
 N9EiPyJBjkEZs1XW9AdQOqDFLf6RKAo=
X-Proofpoint-ORIG-GUID: 0PPAy5l8BBk4CrwVjhjDrv4QJilug66b
X-Proofpoint-GUID: 0PPAy5l8BBk4CrwVjhjDrv4QJilug66b
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b170f7f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=1XWaLZrsAAAA:8 a=3AqtOZqQ5dQJ1qxO5gMA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX0ACpz1ECQLoA
 lAzWB9P50BpcSaWd/bhczAFNFe6l6ZStHXY3CBwogd9z8O8Nb4sp9nYd22TjbOAXKST3AEkfb9T
 NUGojF0wHQBX6ytsf74b+g/UePgi6baxuOvQxDGDlXO+wH5Qne1ToZOgGTKoc9iQSKZuURSVzhU
 bTgWYnxTf1oyG0JBlHyD9Ty25Pq8YlBxv0R2A/eP5s5P/3KMGD8mqhhYrkbiCK2Wzab+4NpIUx0
 UfRfDwdMT/UqHUuegw4EeidiOZFI9G475/DQZ5DhYRWPKeJkOLMNtynmXlt0d2Fi1/2wY8c6SVi
 xiqVadJZhWv6qcmOKZ+lqVX3qQ9T6cnLpLvEwWACmEoV+uuZi4JRcrc6XIQuWkJBmsI2p251ypU
 pPhb9kOb5/dbWRRP/cKKvf9lgiSj7KffMgkrpF0LFqdYpJIYUIeyAznkr3b+TUOaR4Rw7m0ziX5
 1GIXXJ5w7SbkRvqTweg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

On Fri, 04 Dec 2026 15:42:47 -0800
"David Matlack" <dmatlack@google.com> wrote:

> On Tue Nov 3, 2026 at 1:27 PM PST, Bjorn Helgaas wrote:
> > I wish we had a way to use interrupts instead of polling, but it
> > doesn't seem like we have a way to share MSI/MSI-X vectors between
> > PCI core code like this and the eventual driver.  Added Thomas in case
> > he has any brilliant ideas about that.  
> 
> I thought about this a bit, and I don't know if interrupts would buy
> much for the enumeration case:
> 
>  - The DOE interrupt is signaled for Data Object Ready and DOE Error,
>    but not when DOE Busy clears (PCIe r6.2, sec 6.30.3, per
>    pci_doe_send_req()). So pci_doe_abort() would still have to poll.
> 
>  - During enumeration there's no driver yet, so the PCI core would have
>    to allocate and enable MSI/MSI-X vectors itself just for the DOE
>    exchanges, and then tear them down before the driver probes. That
>    setup and teardown may cost about as much as the ~110 us discovery
>    exchanges it would replace (pure speculation on my part).
> 
>  - Polling with a short busy-poll before sleeping already notices a
>    response within a few microseconds of it being ready, which is about
>    the same as the latency of taking an interrupt and waking up the
>    waiting task.
> 
> Interrupts would help with exchanges that take much longer, where
> polling burns more CPU. But I think that's a separate problem from this
> series.

Agreed that gain is limited and I don't see a way to avoid polling :(

I vaguely recall looking at whether we could do the approach you describe
with temporary MSI setup then tear down a long time back and it was indeed
nasty to do.

Jonathan


