Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165804;
	b=2g6toaBBOjD+5hO8FdWqBxQmi2y4QMOsw4Rrt8c8SWrsrKqZDntLi1pHc2N34urC3P+b
	 Ctfi9GbT3l09dlPtVt1AXKjPw11p7PQx+ilwwdWM+Nhq/P0N7s/TtdTJoIDSJmXVUeq6g
	 Adhzz5tEsfj1KcRgKjc3HRaQKF3qEAYgWpWcozozeDjsT30izqOGoCfj8/W5jSh2NmqUr
	 Fo3MCvrF7uspZ4nOH+qtBYOZL33NXj5UvdJ3lQYsJbHBJS/C68ZmEIoobE7mHdyM2EVB7
	 8Is1Ks5M1VkSC6o3cyhvz07rlPlmY/2a4z9+P0ghvIO8Z3XBwsI3rPWvpfR3JCFpMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
	b=1jyomdu0CFcH2TyqOmO6d2un8RMoNU3/XKDDO3ESy05LriXhjjBlFbpBGtpbIDf+BuqO
	 d3ni1oa/ZtjaJ7taQNMvG8HZXKnrV3wLUmFkodz7do54xfztHzsiJMWEjl5fYfPwhQmSZ
	 c6nIZRO1lUYJ0Y4M2oB2K1qDuCLVtuB81OpuAyIj0QrLE/2+w0vkZyqUQETepPWQ+nPnX
	 Tn2+U0I7ONzBlLskAJaI/gI7Jz5on1MTRWhp0cC8xXU+DaBvKpebo5kEz/yIWUiyV/IjO
	 SMdPGJ1sg724n0MU8oKaKk4e1E4ix7CnV3+CU6Y6g7xKOZp4A/wM1qy9sFhz7CaVEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l13BTtgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+UfKEug;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D77606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D77606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l13BTtgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+UfKEug
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J15K5627675
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 22:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QcwALCxqvgwPhwGEA5FjRc
	fFz3+1AvOq3hEdMgc5gP8=; b=l13BTtgv/B3XR1Yz+VlaH3vBr6PL2NhDTxdsEp
	f819giNX2aFgKEiZryg2gmkRciF9T0MRV+j6A14yHr4jbffMVgNdxw/6On6MqUJw
	wVWti4C5vWg+5K8TdNVxt8trquVYY+9vjn3XR4RlTiDBvNLzLEeqapHayGomENeF
	6NDlSWW/MN3Foijh9r7rlTDobfMj7/83v2/t/VokSIxraLhxrlWSv5TZiKA9CyrR
	HHlcPZA88fhUMTGpUknZYbRritkNryrUwTDReYf6YgOfbHRLdECHPeGZB/dtpIb+
	L4NW+iFeZBsEYh1l9PaxbdpdiVC1E91xQfT3E5qn9u+Em8dA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7avmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:56:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b588e4bd7fso8065791c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796165801; x=1796770601; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
        b=f+UfKEugwAOPYsXxB48LXeDPYXsaDUrPM3L5BjfWaGHgi87uv3QPjVRZ+A1htDbJ33
         2Lz2AFH++wKUR3iRllbbENMqL7DsUGoZNSzNSkYB1Kply6v3n94QFQ8dZZN7Vw71BrRR
         StycmWN4YOOpUnNP+pJqBnUPT+xXveb9Rk8yj4vEE/Wwu+X64Aoxg24UWpqHyIeSLVf2
         tOOxJYh7Rvc22ESl+xLSEioT9nYCcziwXKlr4nN+QQgE314og84J2pEHGkP1kdtVgVpc
         ZebRRqe1tSk7dzLNdK7NzjqkLiiUgwdBBpvn2ZTD49pT03OO7YTWpHGD29SnIi+SyKyE
         3Z/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165801; x=1796770601;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QcwALCxqvgwPhwGEA5FjRcfFz3+1AvOq3hEdMgc5gP8=;
        b=sLYCQpkRgVfpkeGmCYaiJ9gPcsdKvuR22xkWtF9any8YPJLnFpWLgiUT9+WZQUeFb7
         aJM4ZYaDCYgrMJO6uxQtrV4zKh5kCDjEIHnI9urB317CTBFPc7Mbl/IkCNcesRNzsKs1
         vzy7z/II2vX5U8Arp0rBcmHUlPnsn/Hfrsn7sLF8deKA//V2F+veLelCqPamDUhqmkfd
         55VaY/HdZhodhr50UsAbjWjJ0T1WWJFqpCfuBzpvF6EKQ0RlRJeukKEOj5kLxLhDbYtS
         zHe6ndRTmy2+/Tk0TTBLk3zl+7U+FE9zIXzQYmqvrw9dnYYZoQYYwIU8CJEs3j999at5
         AgyA==
X-Forwarded-Encrypted: i=1; AL+hErEnUvMgu2cy0a6RPN3VH0VtxLkV5NEi04mGSkbf6m+torudcJUB4cS9BW8ruNwmq2RQ5a0z5c11TpmsULU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QwFFw2D3E7KSN8qzmTJ2nZaBRi7kTIJMc0ghudwK2kwKD+PiY
	1KG9TtthCxuPjmE0PADO6HwUBSgj/DQTzVPqlJQWEUDbpqFJC4hFGx313lfT7S/S3zG5HZLq1f0
	YcI7/+XYuY0stRWSKBSaQTUAWoY3MREKSt0sn24KVB8VI86PFfr6aCthq4OObw1ySC6o=
X-Gm-Gg: AZFdTZerwFGUISZ2QacDf0jwewBLEP+FExjAP06uVxe4u/NF07NEPQB23KA2XPZRdWP
	JJI6+WfBFVj/u3kDK41f/Hy8T7LzljK49B613kpM8b01/U06x0i2ogNc1Ph0ksjsCrIjmtsiESY
	8W4O9WO9QlEOcUoiYsKbsS51SaydVlptIAklpKE0sEAikVpRaiw8l0ESDiATdgFqxdQHKRdgsx8
	xAGMosz9M4biSRS1QezXYT13uy4z3yhtmhK7SiAt6vhfzZi/xzgJMaPK5ht7pjHU0RQyzqwmjEP
	9o4sof1OiLco3wlXyHpaxSWldQBetSA+9FU2KDt2E4Mp34u3IXAh2dAY2LgJpiWiTkP4TYB34Yw
	0J0GHyDFQbLClLDvgUqBs7jDwFxSvE1CmU3wFxUSh5gX0I4x+uMMClmDRa8tYk0i5QilwLBSSMZ
	ULMV054MjFnsL8oKrvXnTVzrHQkg==
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr36215177c88.11.1796165801189;
        Tue, 01 Dec 2026 14:56:41 -0800 (PST)
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr36215153c88.11.1796165800623;
        Tue, 01 Dec 2026 14:56:40 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm85585069c88.3.2026.12.01.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:56:40 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Subject: [PATCH v8 0/4] Add larger page size support for USB audio offload
 path
Date: Tue, 01 Dec 2026 14:56:35 -0800
Message-Id: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKNQD2sC/33QzU7DMAwH8FeZcqaTnQ8n4cR7IFSlScoK2wLNV
 oGmvjvpkNgOKRdLf8n+2fKF5TgOMbPHzYWNcRrykI4lmIcN8zt3fI3NEEpmHDiB4bJBem9T3++
 TC+2EbScbEVASSFBaS1bmPsbYD19X8/nlN+dz9xb9aYGWjt2QT2n8vi6dcOn7z5+wgUZaR10k8
 E7AU8p5+3l2e58Oh20pbFkz8XvI1CBeIOMkCbKx6zpagcQNsiBqkCgQCmW5CZ5LMCuQvIdsDZI
 F6rl0hgi1snoFUn8QYv0iVSDSaCRyihb9CkT3UPUiWn6kjKcIEUCHFUjfIA5Yg3SBXLAhuMCVg
 Bo0z/MPGrD2D4ECAAA=
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Mathias Nyman <mathias.nyman@linux.intel.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX2LhIPbKfgL2I
 HOp3Ev3d+8LWphJtu5QrW1Z08Q79VchainDsFQfICI8qxV6iBBetm7CJ4vAJdyEO4k+x3tFs+Qv
 NwS1Ne1wcJ27rpcDlvjqKyIGMM1w9dK7hngOwQIKa3hqB1d1T0tiFmyoaa9I3+ZxhAAizimnAEG
 G+xl8F4a1WTXPCzUFgEUCogbeLZfXya8YDvTnMEtiFO42K+DnejYgiAlF9f4ttLKHxS6PhEgTpn
 SIG+in1xtKd7Mb0Yeu51shJmVfQXAikRpE7xxvW4kHdsfbJWZwq/S2PLKYUoMniT71o5vNTMLIl
 IqcXVlgkaeyZU+lges5i1J20fJALwypYWc++o2Gg+gtoyNfQC38xBGOffqNo2ZDIVy5O035Q/8I
 UK4In6tN8NKo9r6ZDyWuOZNxWjyMq1l13nmdJitS7uTYr/DziZMeleVShw9a0F1QifhYqcxP0eS
 k5khxBaBVGhYZJrfd6w==
X-Proofpoint-ORIG-GUID: lYr9Ss93T6wErUbjV3zXYIVkMD0lhlPY
X-Proofpoint-GUID: lYr9Ss93T6wErUbjV3zXYIVkMD0lhlPY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX3Vn4MdV605Zd
 0IXjd8V4fCb7FZMM73XsVg43nS77vQY2JgNK1qWwuE677hutfvQNWojPG3ckmi3/z+7ulPDmwAu
 Yfl2q/HN1wTr3Nr06afzWRYadBVw3rA=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f50aa cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=QyXUC8HyAAAA:8
 a=ag1SF4gXAAAA:8 a=iox4zFpeAAAA:8 a=p1Is3fgI91k69P5NFCwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010091

On some environments, 16kB pages can be enabled from the Linux subsystem,
which manages the IOMMU mappings for the audio DSP within the system.  In
the current design, the following assumptions break when 16k pages are
utilized:
  1. xHCI ring size is equal to PAGE_SIZE
  2. Ring addresses start at the beginning of a page

When the USB offload driver maps the rings (w/ the audio DSP SID), it is
set with a 16k granular, which is a problem, as several xHCI rings could
exist on the same page.  This is because the rings are currently allocated
from the segment_pool.  Hence, potentially mapping non USB audio related
rings into the region accessible by the audio DSP.

To mitigate this, sideband rings are no longer allocated from the
segment_pool.  When PAGE_SIZE is larger than TRB_SEGMENT_SIZE, xHCI
allocates the segments of sideband-tagged endpoint rings, and of the
sideband secondary event ring, using dma_alloc_coherent(), which gives
each segment a page of its own.  Before the USB audio offload path is
enabled, the USB audio data streams/endpoint are not active.  Only when
the class driver issues a usb_set_interface() call (done from
snd_usb_endpoint_prepare()), will the xHCI allocate the transfer ring
resources.  The offload client driver therefore tags the endpoints with
xhci_sideband_add_endpoint() before that point.  The new ring allocation
flow for sideband/offload clients will be as follows:

handle_uaudio_stream_req()
  ▼
enable_audio_stream(subs, ..., pcm_card_num)
  ├─ data_ep = uaudio_find_host_endpoint(subs, subs->data_endpoint)
  ├─ xhci_sideband_add_endpoint(sb, data_ep) ← ep->sideband = sb; ep->no_pool_alloc = PAGE_SIZE > TRB_SEGMENT_SIZE
  ├─ snd_usb_endpoint_prepare(chip, sync_endpoint) ─┐
  ├─ snd_usb_endpoint_prepare(chip, data_endpoint)  ├─→ xhci_add_endpoint()
  │                                                 ▼
  │            xhci_endpoint_init(xhci, virt_dev, ep, ...)
  │            new_ring = __xhci_ring_alloc(..., ep->no_pool_alloc, ...)
  │            ▼
  │            xhci_alloc_segments_for_ring(xhci, ring, flags)
  │            ▼
  │            xhci_segment_alloc(xhci, max_packet, num, ring->no_pool_alloc, flags)
  │            seg->trbs = dma_alloc_coherent(dev, TRB_SEGMENT_SIZE, &dma, flags)
  ▼
xhci_sideband_get_endpoint_buffer(sb, data_ep) → xhci_ring_to_sgtable()

Similar logic is added for the secondary interrupter path as well.  The USB
offload class driver calls xhci_sideband_create_interrupter(), which will
be responsible for allocating the secondary event ring.

xHCI core remains responsible for freeing these rings, once the endpoint
has been dropped or the slot disabled.  This also covers disconnecting the
USB audio device while audio offload is active: usb_set_interface()
returns early as the interface is unregistering, and the rings are freed
later, when USB core drops the device's endpoints.  As xhci_free_dev()
frees the virt device with interrupts disabled, where dma_free_coherent()
can't be called, those rings are freed after xhci->lock is released.

This was confirmed to work on the SM8350 MTP platform, with the
CONFIG_ARM64_16K_PAGES config enabled, alongside tinyaudio binaries:

tinymix -D 0 set 513 1  (Enables USB_RX multimedia#1 path)
tinyplay -D 0 -d 0....  (Routes PCM data to ASoC platform sound card)

Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
Changes in v8:
- Fixed random file inclusion in patchset#2.
- Link to v7: https://lore.kernel.org/r/20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com

Changes in v7:
- Rebased to Mathias' for-usb-linus branch
- Added some fixes tag as suggested by sashiko
- Link to v6: https://lore.kernel.org/r/20261109-16k_offload_v1_b4-v6-0-858c6e0e007d@oss.qualcomm.com

Changes in v6:
- Reordered patches so that offload works in between changes.
  Specifically patch#3 added a change in xHCI sideband to require
  the sideband ep add to happen before ring is assigned.
- Fixed sashiko bot warning about the cleanup path in qc_audio_offload
  during error cases.
- Link to v5: https://lore.kernel.org/r/20261103-16k_offload_v1_b4-v5-0-67184126e91c@oss.qualcomm.com

Changes in v5:
- Dropped the offload client owned segment pool, as suggested by Mathias.
  xHCI now allocates sideband ring segments with dma_alloc_coherent() when
  PAGE_SIZE is larger than TRB_SEGMENT_SIZE.
- Free rings that are not allocated from the segment pool outside of
  xhci->lock in xhci_free_dev().
- Modified the xhci_ring_to_sgtable sequence to address an error from Sashiko
  where it questioned the safeness of virt_to_page.  Leverage
  dma_get_sgtable, which will call the appropriate DMA mapping
  implementation.
- Link to v4: https://patch.msgid.link/20260909-16k_offload_v1_b4-v4-0-f24a86617597@oss.qualcomm.com

Changes in v4:
- Split xHCI patches from xHCI core and xHCI sideband.
- Make the dedicated offload segment pool optional for secondary
  interrupter creation. (xfer rings support this already in previous
  revs)
- Fixed some inter-patch build/functionality failures in
  qc_audio_offload. Incremental builds between patches now
  work on 4k pages. (16k support at end)
- Link to v3: https://patch.msgid.link/20260903-16k_offload_v1_b4-v3-0-135928dc2408@oss.qualcomm.com

Changes in v3:
- Moved sideband segment pool assignment to when a sideband endpoint
  is added.
- Address an issue where during USB device disconnect (while offload
  active), where the offload client driver is freeing the DMA pool
  before xHCI core is able to free the dma allocations.
- Update xhci_ring_to_sgtable to correctly allocate and fill the sg
  table which capture rings within page offsets.
- Link to v2: https://patch.msgid.link/20260828-16k_offload_v1_b4-v2-0-8a46369ebbb6@oss.qualcomm.com

Changes in v2:
- Moved from using alignment_req to having the offload driver maintain
  its own segment pool.
- Fixed OOB condition seen in xhci_ring_to_sgtable() and will capture
  page offsets properly.
- Addressed inter-patch build failures.
- Link to v1: https://patch.msgid.link/20260824-16k_offload_v1_b4-v1-0-49a6be60ca30@oss.qualcomm.com

To: Mathias Nyman <mathias.nyman@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-sound@vger.kernel.org

---
Wesley Cheng (4):
      usb: xhci: sideband: fix ring sg table for sub-page TRB segments
      usb: xhci: Allocate sideband ring segments with dma_alloc_coherent()
      ALSA: usb-audio: qcom: tag sideband endpoints before ring allocation
      ALSA: usb-audio: qcom: fix xfer ring IOMMU unmap on 16K+ page kernels

 drivers/usb/host/xhci-mem.c       |  63 +++++++++---
 drivers/usb/host/xhci-sideband.c  |  93 ++++++++++-------
 drivers/usb/host/xhci.c           |  13 +++
 drivers/usb/host/xhci.h           |   5 +-
 sound/usb/qcom/qc_audio_offload.c | 203 +++++++++++++++++++++++++++-----------
 5 files changed, 266 insertions(+), 111 deletions(-)
---
base-commit: 7599c0ca3e9e2b3676e83b17ab33f73dfae12ea6
change-id: 20260824-16k_offload_v1_b4-3d1460405774

Best regards,
-- 
Wesley Cheng <wesley.cheng@oss.qualcomm.com>

