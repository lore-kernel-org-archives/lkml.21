Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897833;
	b=dAHYFC9YDAE7B8jVyFCFKGpAFW1P6daSoKYqVs9CnAdodRuTQe/YOJgxyxOhHFpkLRCz
	 U+6nlFfoDFdVR1j83Br04TWExixrtNf2Hg9Wuczqc0opWgrmkEkhINXX40mAEIavhFgx5
	 kbQkjMrzATfJ/cElTZxry5iZxg3inLj1yYrSwjJaEqPCDgMpHN+1se0JiHRifWRefzGUZ
	 HdNlLUjTv4lIfGDvH2cq1/VMpPrOaIP7HKvbqTWdLaHsWtejolT+WjjI/JCNW4iUn5sGo
	 yz0iHHnA2EeLGjGNjU1CjEg+Ien5lbpJf5t2aZgDM56F97c42Gk45KObiFKP/IDX5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897833;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=FKEQ93B6Q/fVLvA6SaNS8kvTr5y8vKmttqJNv5L0kU0=;
	b=37B2/1MKXnE4HlymmTOS7rSZl5pJAB3darvB11m1Tpv8Bj4Ki9D2Am74qYgsGTjOYlMj
	 zwM3+zIKCnHFIypP9V7dT3vhR5ceWyJm1xSGXVzuvSh0ziwgDZoTMhcr8LUX91MuqEnIS
	 NWR2bA/1oIp/IHwRLALYn78ypRZtaNx6oKqbWHbhpVM/OBX168p55sG8VNkmA4o1eWZ/x
	 oUJzQNSBuvxz+KF4XH/Hjo3TAJ93dmbrwiM6S99SvtZgG1leEFUsCNXzJ3nBTvgut7D5+
	 ucgI5ujZiC018zjbTsZ2isumToR16vX4ZcDWCVljtyGzy21oYManHGk2q4pkQp0fqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b="tfQNTB/o";
	arc=none smtp.remote-ip=57.103.88.158
Received: from outbound.ci.icloud.com (ci-2002c-snip4-7.eps.apple.com [57.103.88.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4FD606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4FD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=tfQNTB/o
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-1 (Postfix) with ESMTPS id 93E8A1809C80;
	Thu, 10 Dec 2026 10:17:09 +0000 (UTC)
X-ICL-RepId: 01a25f74-f219-769d-9508-a19014573489
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796897831; x=1828433831; bh=FKEQ93B6Q/fVLvA6SaNS8kvTr5y8vKmttqJNv5L0kU0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=tfQNTB/oIV6N+Q+Z2QHKu+Y1zD9R3eymSaJTWDA4OT/zrL8RPyjt+gSTE0KOHdmOZoa+n3okcCPT7VrwtMAWG0LUaPtR7n46g9BVlLKERMOVIIf+3livOow0tHYTwwdy5g9dIzqtXj94iOkkEwZEhaZuKpP3/MVLnkogavgUNZt+yMwdbWWo/LaNeoHoV/WyxA4q37fYGbmeXW4qdh+jQGogsWfafD1OICmX5zpUVVGu9tYVrw+8kldqIEITXCIEV5XrdkDU/YhjqUunGrLpJGw9Q/JzxeswXGaDfy3gtBe20cN/3F5HP2b2mRvC0OJSzMXiEE/nBPCB8aBkInr3Cw==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-1 (Postfix) with ESMTPSA id BA66E1800AF7;
	Thu, 10 Dec 2026 10:17:07 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: david@kernel.org
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	pedrodemargomes@gmail.com,
	xu.xin16@zte.com.cn
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Date: Thu, 10 Dec 2026 13:17:04 +0300
Message-ID: <20261210101704.54507-1-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXwo74JK+Xspi3
 kmUUC0PqTUVkufGrzbrqyXIzFm11ZsJij4Jcbqu/sNwDmeEhQohCsapdOuBWU/x4bSUrf/TosX3
 BTda5wmK+wykGLlIg3NJSG0RO5q1erU=
X-Authority-Info-Out: v=2.4 cv=KcJHIgYD c=1 sm=1 tr=0 ts=6b1a7c25
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22 a=NEo9hPIX8xuL9zIVVQEA:9
X-Proofpoint-GUID: lH3rTwNfRBXXHKt9398Ql6QdGHLh4yYw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX15BI0eKN+L8F
 prOHOFIRN2WSXrH7a2qWpHGWXMlQxk8UR7imO515/lSDu0i6JJdaSU/0GzFiPD+0e+/Xuo+wdER
 XDvHd9wIs8/rjbfPJ1gRf6/Ybw2I/Fj9usTgtY1Xg56Ct5NB/OKFLY9ZGdyFHOw4xqSlPjadJUZ
 3+nz8wUB5Vf/78B2+kvSGblL3fcmsBpCPHKGsmm40YfcIFnzYdNojL2jOQJIny0/qIFVEccEkxC
 VT3ba8kihKkZ13+snypIdknOvBtQnjiSBCrYSoM5kVtJYVwSNDC6SRsbTWyWWOINfWd7gKoHkAk
 pV+edq90ed6ckvnGCB9hb5L0jSVQpX/kQifokibvejJZk+xOXN65Q3LSSnyIEk=
X-Proofpoint-ORIG-GUID: lH3rTwNfRBXXHKt9398Ql6QdGHLh4yYw
X-JNJ: AAAAAAABDHH6In+aVU1d6sgWr95T8bvrwiB0aKa6k+zkJsMxeTk1HwrZjziIpCpI1o1NcY
 gP6a5xT3c1zkjz5nVmgn2pz4jPHerysV2FhmPad04jTlez11g2fx8xeHPh3HMQ1S3u57AI
 AWS36KEO0HCy1BWRo7QJpYI4/x+VnWBIgLMFacWsMOcPfsE4zYSD7bLDeyw/fe3z0AQ+Vo
 auSGi240hnfsm8lPiOxa3hVC/awmBRk1y/IbYlrsUe+n+mi0FOlQpRD9IQRobi4QZQAl8o
 6hfR8Okk2VqAkTWzZ50fWbq8wM3F/O0p9XPD6rq+v6x//y4pcpptzyMyPM/JTHbxw0VpGM
 TZuQexfsOHhGR2g7VvD2Pa9gPeElcwzIIDQ+HxVHN0VJKdob1f60AOkBlIxVlHoUdA+abP
 trchaqn6GeJNdLl8ETpstcjfEriBrY0bAv/aFyegUv7gJ2ZhSf9qtgXO5brutiXEItKI89
 Vw21Ck8c+WnuEISiYYl4H7GKxq/lO/vD+/jrm68/zv3yyBwEPaYSMOlsp+m22YrK3tGYnI
 aMFm0EVM6yFs0ony7f6ZiH9/A3yW5vGrpvwPHmwLS7s+p2/M9btEKSi82xkFP+MOByXoLo
 A13nKwXtMQhix1zViBQTjX590RFahy0558jcURxacwT9sCfXMvisuqL4jzKEiGPVUat8Mn
 SoDBF0A/8/D32tDNxj1rctsh83BERNVdbEJO/kv6HWA3Fn7lJQZ9wBEzAFIp8DVPQaFtVG
 2PrbiLi0MnyxLzIkmA/gmagVdZ3fjTDqaoVW/EH2Kk/MuHcnvxTUXO3Y319vU/0Gt/ABLt
 Bk+1Crm1YxUIL+SK7OrFMHHH6HsQpYBTTppq+iPwu6FbW+XIC3W/JRDj8ExvvWpVnq5on7
 QU7waGxohaRWsoBMX6FB6yo4LfMAE1yRnLueNzufdmWzvqQ03+a6Ap/FJjaDO1n3IOiEoe
 u/wX7ekVKODSGJVpv8JxbEwQzEMsZ7aJ7kY3T9qGGcKugj+S66XsPbtSNv9KWXgKbBGtk2
 8lWjvmtKYNUcA8Qjm5A6zipVfKOBUFFeBTsJjS0xM5xRmDE+chV/0Zc2Lk5TSfWug8tMx4
 BKj2fwH/3LuhOcEkNAXA/ZbQU1JrtIdug7QYPWOZZPjkFffnSSAMJJ0UeQuuirfQrDawFB
 ISkkgrqpxhlveiiN0fuhCtWtyTf4dzbUw7Ixs01DJcE7H4moN5R9UwI09Qz4q8hTVWhyFA
 LVM2zvCzJoZ+lXDvcElWHlxhvORD77kCKjqwtlub4Sqh1vsj

Hi Pedro, David,

David asked whether the lookup cost matters with realistic scan settings.
I'm not really sure how representative my setup is, but here are my
results.

I tested Pedro's RFC as posted on our 6.18.66 kernel. For the static
test I kept 64 MiB of distinct 4 KiB pages unchanged in an x86-64 QEMU
guest under TCG. I measured ksmd CPU time over four full scans after
warm-up and took the median of three paired runs. Then I added two
copies of the data to check deduplication.

Config:
    pages_to_scan=512
    sleep_millisecs=1
    smart_scan=0
    advisor_mode=none

Test results:
    Metric                             Baseline  With RFC
    ksmd CPU seconds per million pages     11.69      5.07
    pages_sharing after adding copies     32768     32768

I also tested on a hypervisor running real VMs with dynamic
workloads. On each kernel I measured ksmd CPU time and the increase in
pages_scanned over 15 minutes after warm-up. The VM mix and memory
demand varied between the two windows.

Config:
    pages_to_scan=20000
    sleep_millisecs=300
    smart_scan=1
    advisor_mode=none

Test results:
    Metric                             Baseline  With RFC
    ksmd CPU seconds per million pages     1.599     0.825

Pedro, are you planning a v2? Would separate measurements for the
stable and unstable trees help with review, to see how much each
contributes on a VM host?

Thanks,
Vladimir
