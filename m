Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316822;
	b=Z1Tby4jjH7iyiICeAXZNHOy+6iPphDcp6U67FVGprCzctBbyUAXMjc3I3/ejOt1fM1ej
	 k99WTjNd4eEIrQMlfhX+u6F9r1wzNGIlcURj98lT6TbnZU9lkQ8MvnPd2POpG2Utd6N+7
	 OlTYElEzDNttpogIXXXWi5TTVxbh/c2ul3jB1HMBJdzr31IepRhEU+J3FXKyEwwfk5L1p
	 cmYjh6llcjU9qRL88KO4EfAr5vKnyRignnn+iy7Zdi3TAHFa8BTaguCG7faOIttUEtPlk
	 3LpEVdPvX4/S3RyNN4rdMqd7NYYMTkqE1OAeQh2AIKZWUdqvj0DFggjYdxfrKg7tL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
	b=xQO1nWqcFe03LS4st1EFEyUmiEv+kmgsEujwiHMwdg0HUrL6sdvrDSUGFkISgS4dR8mo
	 jm+w+Oa/J/UCmPGeNYp4h/vMfLhjOOhC8y9HjMFD6QPqea4H3/eN4//+GGCm8ogcN4FMt
	 51uCTjCunqln9RwEEnwyifGGZm9jJh2NFcvT75YmOunoROL/uPsXdtx50oozf7pTsCa9T
	 EJup8UvKJtm0LkJNuMSzzGZXaRTzNi/xZdWYtKZb3w0jIhKnN+odWD0ajqQNDgN7dsdrD
	 nO3OW/gU3LC+xeh7IAB5OEQ780VmmkTKqDllaR4agf4k+0ZeCjAqkx/bSiVOr2BmOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSDrVk3z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IelCw7US;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57088606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57088606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSDrVk3z;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IelCw7US
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmNTn1101121
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=877aig/VrSf2rbFOWoLE7h
	wEjQNLN+K4nU1TWbuU7rw=; b=HSDrVk3z5n7VbedIzNcFJ5VDow0JswofcpylKF
	McvGVKZpi+BaToSqBoevKhFJt9Pqz8EQp4WrXi/476od5z3N1sgpQElwYbxzy/Of
	yVDYX9vCwi5nM7NkIcxIjwMUlqz5riFwB4MNfHFj7bwJ8MCuhYP9eCintNsXaMTi
	UnRzUrD3QFjd5H+BXJUOuExw5iFEqle4AyFrLDVF/updG4l/e16sj7N68UTMoEHi
	Mlo8kTKdgKZiXvA0a2w0aRgHRkCeVdPdEqyDkN9BUmHOf127MopMEmxnQk8M1Bpa
	4mDVr7PgR4ln7s+fBv4/WJQ/ZSbKHYXU8gOcDuQbu6qdtv1Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjsue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:41 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d32175c486so21245137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316820; x=1796921620; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
        b=IelCw7USU0GR/BtuGvzqY1Czf6aH/jf+FutvYT4gtIof5TimVmoS+1AOl2jLKXXVkr
         SbiW4vt+AC/PeU412pBh/jsXOSQYq69lxqPAIN9IwHl9g5I5CZwIqyX00/TkBUGLq4xD
         zAfOzxOwSHstdlXz3VDH0UaMP60c/0a0tyjikHvUy4tKKEhP/MrGN4nRkewGuQWcbbOQ
         kKsk6HCvT42j8hUIXqQkHuRGVQZfbiuug3+15IRStYG5vY6xR3AFra8WMQi8yr9BliFV
         sLC2KNDrPxGfzU0rPR3Xo0DKjXUmuqPMiB09z4rjOTCs/p1QqZRERJAbcdsqcyaxXobe
         s9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316820; x=1796921620;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
        b=QWvs3X62t4/COFdSQgnW28MWBleKwPaw8qoyZdGEMSs/UFAaEHMOww9cgirP0upzMk
         nuLGkCL0jqW5l5IsEWJSaiEGL6YNNwbPAOiFaMcyoeD24ro2ImZgr++oxsU/pw0x8IBo
         Nwf2KidOgJuVGYWgZwnYBxQ3oyEPvPqxmMbuPspBZK3/HSSGa+XHbsxBp9SaNDeQys8g
         r1hlLFGBdS1VqI1swlWns5/pbkCe2uwAAJDtxZSkodaxI3BVQy4+T8bc94NP4HL8vjQC
         DWhZWx3Hhukia9+QuhvDN4v+WMRDFqXs5kANlQScQxFgYYpYzaHczdxf/asrVsT61LP5
         Tt0g==
X-Forwarded-Encrypted: i=1; AL+hErFhqoVRbAGdVRIMq1tEFrqAP+L+ITnR+kAER/zBkl+TXhOEAgryshdK1kN6iWAJIxPsLW8TMJud7/OrqSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z94Tcz35b4qDAM6M2nZ+hP5rSGsaEnYpN5cW/4BQQaO5zao8R04
	YYtMpECWF69j1hsTWWEyEovc0I8ErTeb5+l39/Em6L1GYvE8dfIp5OHNLKob1Glt9W4FcTqaemC
	zkVP60J9DL0xq6rldepXWzwlwnWUbeczZiFgyGERtkyLRxQHRfH24/jAUiCqspcy/33A=
X-Gm-Gg: AZFdTZdz60d8DaLWJOGGUWYw7cJyHSIwd0Nu6CqCJyxmHF+YWRlvH8WxzBdnHh1NpDK
	3cZzo/5kXjkn4iHj/7VyiG7zEWSx8dXkS1W8V+RwxHxLFxYI4GCI4PogPLTnPriZQylo8CG/GzP
	eQ0k9hAryfMSi+WkbVBtMeuNkf7RE9p0aIbK1S2IoxL26NrpFjIeDMs9unkaIOd0S0CMiBtfRY3
	15TnxjdycYZChA04q7EHr1MX7HKzv/oShUA1yimPpQDwc5awGgS0uR+korif/v6Bfug7kY5UjkR
	LCFUfK0F0rc/ZoAJkMSIQGCjWrUY+ZnLYoyuAldSL62Pi57FKu5CZgGFiItizzGq/+7NHPuz6js
	nTqoK6JuuVdxEe3wjbIO1qCPDjOp+Hu0dWnRkr8dcdN7yIeohy5l0Nw2wH8c3qcKqWoJ2wFQZo1
	ViF3lxdr/8cX6wCXDvBm5lxowlvcqiZ+EQRp9e+NOZd48lh3WqvRtJrAnFjIuakRtHI19ZpEDrO
	mbY6j4fsPHOasZ2QMdlT4gPD19a
X-Received: by 2002:a05:6102:442a:b0:7d0:5688:f4f3 with SMTP id ada2fe7eead31-7d72b368b6amr27338839137.1.1796316820127;
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
X-Received: by 2002:a05:6102:442a:b0:7d0:5688:f4f3 with SMTP id ada2fe7eead31-7d72b368b6amr27338807137.1.1796316819561;
        Thu, 03 Dec 2026 08:53:39 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v4 00/14] media: qcom: camss: Report the hardware SOF
 timestamp
Date: Thu, 03 Dec 2026 17:53:35 +0100
Message-Id: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI+eEWsC/3XMQQ6CMBCF4auQri2BAVrrynsYF6UdpYlY7SBqC
 He3sIIEN5P8k7xvYITBIbFDMrCAvSPn7zHKXcJMo+9X5M7GZpCByHMouNEtEW/evCOOGSipbS2
 UVSwuHgEv7jNrp3PsxlHnw3fG+3z6bjt9zjMuawHWamGlVkdPlD5f+mZ826bxsInrYUlUawIiA
 aVRVYVlYWX1hyiWhFwTRSSwrIW2am9QmQ1iHMcfSh5w+TMBAAA=
X-Change-ID: 20261123-camss-hw-ts-e0297adb69d9
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzrcpLEj9hP2b
 41cAmTUmVIYvzEIW62aSC80p7L5kF9Z1UE//haL8iiz03cHInKk8uX5Hjn8vnfudBTsM7/oQ/o6
 9Tjy0oHTWcL8m7dIVo/uZCq0IpLU4cfwJ+mJVxUJlY+maXNXYf4VE+iwQuM1CnFd5Nr/E1lAcB5
 LNz6lOiNYONbVNMTk2zyG2DdYnHnG68WxbMWc7qwMbWb0x5SyldQvhCoRkWPaBNt/kxoSIMyi5Y
 TzwFdU/PgVYtUnSs3SQ5l6q/hDrRCQNoX7YiE2lY1SSJ6vdJfBuPf0ZfECF02bifC4WLGan4NzD
 0I5QEd3/bxzXm08J2Oj7I1ZVbt0kMmkssW4QaxLGN9U4PZs2UG8/NJmDqXq2eZ3M5m3etTtX5Dg
 HEkZ/m8WqNYLjdESmFaiTH40ZPKvJvF451T5nWgr0omrgMmd6btXg1mlq3JB86R+QXWK2uR39UQ
 EXd5kUhWBi3J16cTsCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX0+gq1bpksIfB
 HzeQh9w3vrd4fzqQvxNOMs/vkooluQOanmLJSckt55MD+VnuP6HhapLNv5HfhL3eWntKLWCzj3Z
 ER5EQQAbl9JU13+NcRvszl1n2i1hAyI=
X-Proofpoint-GUID: -8ytTGv7w_Zb5bz0WdBQkEiRv8EjlErs
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b119e95 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZJoVYVWXcryCK-uumSMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: -8ytTGv7w_Zb5bz0WdBQkEiRv8EjlErs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The CAMSS CSID latches the ARM architected counter on every start of
frame. This series uses that time to stamp the captured buffers.

V4L2 defines vb2_buf.timestamp as the time the first data byte was
captured, but CAMSS stamps buffers from the write master done interrupt,
once the frame has finished being written out to memory, which is about
a frame period late. The hardware value is free of interrupt latency and
is directly comparable with CLOCK_MONOTONIC, so it can be correlated
with other timestamped data such as IMU samples.

Patch 1 adds a helper to convert a CSID source pad to its port index.
Patch 2 adds a CSID operation for reading the counter latched at SOF,
converts it to CLOCK_MONOTONIC once in the CSID core and keeps it for
the frame being captured. Patches 3 to 7 implement that operation on
csid-340, csid-gen2 and csid-gen3. Patch 8 uses it to stamp the buffers
and patch 9 reports the new source to userspace.

Patches 10 to 14 then stamp the buffer the write master is filling
rather than the one that completes. Reading the latched time at buffer
done is late enough to be wrong, with two frames in flight the done
interrupt can land after the next start of frame.

Patches 4 and 5 are picked from the timestamp support Bryan shared
earlier, with patch 5 adapted to the operation added in patch 2 rather
than doing its own conversion.

Tested on QCM2290 (Arduino UNO Q) with an IMX219 sensor. Over ~1030
consecutive frames at 60 fps, the jitter of the timestamp the CSID
computes, measured as the residual against a least-squares fit of the
frame cadence, against the interrupt time it replaces:

                        hardware SOF    interrupt time
      median                   43 ns            356 ns
      p95                     113 ns           1135 ns
      p99                     139 ns           4901 ns
      max                     181 ns          10680 ns
      rms                      60 ns           1123 ns
      cycle-to-cycle           72 ns           2658 ns

That is 19x tighter in rms and 59x in the worst case, and what is left
is essentially the 52 ns period of the 19.2 MHz counter the value comes
from.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v4:
- New patch 1: add a helper converting a CSID source pad to its port
  index and use it instead of the open coded subtraction (Gjorgji)
- Patch 2: group the SOF sequence number and the SOF timestamp into a
  struct csid_sof and hand a consumer both at once through a single
  csid_get_sof(), replacing csid_get_sof_seq() (Gjorgji)
- Patch 2: document what csid_timestamp_to_monotonic() returns when the
  architected counter isn't driving timekeeping, and note that the
  counter width and rate are kept in the CSID core because every
  revision implementing the latch shares them (Gjorgji)
- New patches 10 to 14: describe the buffer the write master is filling
  at SOF time instead of the one that completes. The write master done
  interrupt can land after the next SOF, in which case the buffer gets
  that later timestamp, and with two frames in flight two buffers can
  end up carrying the same timestamp and sequence number. The CSID now
  hands the frame start to a consumer as it happens, and the VFE reads
  the address the write master is writing to tell which buffer that
  frame belongs to.
- Collected Reviewed-by tags on patches 3 to 5
- Link to v3: https://lore.kernel.org/r/20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com

Changes in v3:
- Dropped the v4l2-event patch and with it the event timestamp. The
  series now only changes the buffer timestamp, and the SOF time is kept
  for the frame being captured rather than put in the frame sync event.
  Reporting it through V4L2_EVENT_FRAME_SYNC needs the core change and a
  decision on the raw-value field asked for in v2, so it comes
  separately.
- New patches 5 and 6: implement the SOF timestamp on csid-gen3. Titan
  690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, so patch 5
  picks the register per SoC before patch 6 reports the value.
- Patch 1: fall back to the interrupt time when the CSID has no usable
  clock snapshot, and keep the first SOF of a stream on that fallback -
  the register update arming the latch is only committed at the frame
  boundary that same SOF signals, so no counter value is captured there.
  As a result the stored timestamp is never 0 and needs no fallback of
  its own.
- Add measured jitter numbers to this cover letter.
- Link to v2: https://lore.kernel.org/r/20261125-camss-hw-ts-v2-0-24c955e43d75@oss.qualcomm.com

Changes in v2:
- Patch 2: read the latched counter through a new csid_hw_ops operation
  and do the conversion once in the CSID core, instead of passing the
  time into csid_sof_event() and open coding the register read in every
  CSI decoder (Bryan).
- New patch 7: report the timestamp source as V4L2_BUF_FLAG_TSTAMP_SRC_SOE
  on the SoCs that can track SOF, rather than leaving the queue
  advertising V4L2_BUF_FLAG_TSTAMP_SRC_EOF.
- Link to v1: https://lore.kernel.org/r/20261123-camss-hw-ts-v1-0-7b62dda6d7a9@oss.qualcomm.com

---
Bryan O'Donoghue (2):
      media: camss: Define timestamp registers for csid-gen2
      media: camss: csid-gen2: Report the hardware SOF timestamp

Gjorgji Rosikopulos (1):
      media: qcom: camss: Add csid pad to port helper

Loic Poulain (11):
      media: qcom: camss: csid: Add an operation to read the SOF timestamp
      media: qcom: camss: csid-340: Report the hardware SOF timestamp
      media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on Titan 690
      media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
      media: qcom: camss: Timestamp buffers at start of frame
      media: qcom: camss: Tell userspace we're using start-of-frame timestamps
      media: qcom: camss: csid: Let a consumer hook into the frame start
      media: qcom: camss: Stamp the buffer the write master is filling
      media: qcom: camss: vfe-gen3: Report the address of the current frame
      media: qcom: camss: vfe-680: Report the address of the current frame
      media: qcom: camss: vfe-340: Report the address of the current frame

 drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
 .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
 .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 ++++++-
 drivers/media/platform/qcom/camss/camss-csid.c     | 145 ++++++++++++++++++++-
 drivers/media/platform/qcom/camss/camss-csid.h     |  44 ++++++-
 drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
 drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
 drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
 drivers/media/platform/qcom/camss/camss-vfe.c      |  73 ++++++++++-
 drivers/media/platform/qcom/camss/camss-vfe.h      |   4 +-
 drivers/media/platform/qcom/camss/camss-video.c    |   2 +
 drivers/media/platform/qcom/camss/camss.c          |   6 +
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 14 files changed, 424 insertions(+), 37 deletions(-)
---
base-commit: 9bac1a31a7d2c1b9022913e52adffaff63c0784e
change-id: 20261123-camss-hw-ts-e0297adb69d9

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

