Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704337;
	b=KRzgoR7X62e8oBzrHmN6AKUOx/QHzsl+K5ZV7Qlaud12IcGqp7YwsI7N5nOSQTdb5g7D
	 71gfMPJv/pKj86O1HJhVWQl+EMk2jwrrUAlvcrwgZJ18lTVczaSo63oeKxJiYSV9n0Twl
	 v6eZlYYcp6t311wPnlxz1TyPqLqXrWKR5qE1CS850ixGwVW4CWn7quPl7UHL3Q0uf1eNd
	 cBkwJIgiLujWtKJdDJ3k56W8+MTWESNUVZufoRPUnV0sGbdnqyeoPbmdmgZmLNRIxyVec
	 NG/t2qLwk49R5doBC+7EqKqlxVEXJHwgv0hRZ7tpWP55ta2eMHdDSA1Qr0kXJEl28dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
	b=WMXz9RmBUgjVn9YceRgImm3E/WsRAKQPzsQoNsAnzSxPNUBzOGJJ/fTTDX9Qb+dC4aQf
	 P9AubBefXiCj7XEf/uyJcYWEYp5+RngNZx2KyeSgvR35yRlhswEBNNr46DvPoy1yXE6l7
	 zxcuD4sBxE3BKpk16JHPLrODfI126c4qM+6SdkIHJrCqsSwMzjs1NgM49ha9Sx1STdmUv
	 mNALXDdc7KH75QQ+7pUHbCzusdiawqhoc6OVOui1kiSBYEVgXYf9BFjEh3kHsWGOTpZmd
	 mvSAizBStGpBPpmitwBVOFey7VBVNdT9cQ1B6PYi7ayXREZL5BDIPsRI/mM4W0OMDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBd1RMQl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Rzd/3ZGH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F2C606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F2C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBd1RMQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rzd/3ZGH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5tstN026713
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzD
	lWLlnJDc=; b=XBd1RMQlUWA+D0ATro4ry2WxCogNGWE2Zf/HpYzjgntf03TeyCa
	PcvBJOaV9J3gD/U3VcZrX32bOOAg9af7AdZqcvknXIg3DhE4Y/Qgcc+NF6Bp7QzY
	LCEHTMT9T40LauJO+LWeSMaxnJ+1iiFfSeWehFKv4VwfsDCAGdbzP6GIiC21kPgD
	6CNuQCemDR42buQEJLg1krQauxoqHqalC8I34iJiuun1SBfsHyYQycEDl0y2pmRW
	e1aRMc3vnjfqnY86EwvoE01+E8gC8pdl6uzyF0EOvFsgPRmTsF0DI/WEbj5Bra+0
	7z0K71epqT+9zMSyvKChW3suhdiHRXINQsw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grphj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f29f39a67bso3922781b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704335; x=1799309135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
        b=Rzd/3ZGHLEje4FL5fl7zmDl04bmhAwNzCW26szcbMUv71b8O5Gq+cixnN1elgzHfps
         dyNTrcmEp9fqsVOCaTpMSJDzHefibSPUZu6sHcaoCgWGsZvAP6rGYjU6/VY6JGxUMTW9
         RAo/hev0NbOuE6fepx3i6OroAkGomGNnO+7+S7RnypBRjqwNQwbDzvwO0noxqGR91fdu
         KoYQDUdQoK7KdsL3ypxQzoipUlvTjOcakdk8xh/IpaAzMoQ5XAoF8yds29IUYStH37R/
         abLpGvqnMPoehTj3Z8lW94IWHP0f0BYExlspB73KTIDFV1aFAdg7MGgtk1bLiRR4HeeK
         4uZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704335; x=1799309135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
        b=XNNc/BWKfKa9/SdJFYWgf9lmMBxgM7Rg5G3NhxuWbkcYQrULKA6CwaebfdkXFfj7uy
         a0/uhCTx8pEPqteGBcRk7rPOVgtC7bZ4e8c6GK17LY/MyImW6gvhPwKDZg55PeWU9O7Y
         B1Y4wa5p0zEI5VFAHiYU1CrdyagAOlmbS5Z9WzIRYEtZwllnT2mXadY25/230l0ltUOR
         UbpDX6dJKB84DimgQJ7iC1agR2CDgBjCrGRR8W1LKbY0Y+tEC9FGe4SD/JYulsdMntVL
         bxwL/kx8ueoo9cQg7c9wUwl56ObMBvFDBqCXLBzqUyDw53isk291Xe0bF7sgTIVk4q+e
         PgXw==
X-Forwarded-Encrypted: i=1; AL+hErEuHk0vpJirC+OjBWlrYAd2zsnocaxqAMhCX+G9uKmwBGZPYrogASybWjT4CdbHkw65dGK2B+d2a/wJYx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbXV4pZSwOf8ytJl0NQ2gKanrg+BwjQ0LrAFWKSmbk9Txlw5GT
	xD3JTlITDreByTVGe8y5FxGPNHkCUHmiC3Sb/itwLb93iQDRXcVdBuqn89ouc/98q8LcrqPP4zF
	m0Dau8vBRvsH6aG6o9uEFWHeD/fAgNmjtcS2syBq5o0unAfO5ar5YOhgHirhdiJPF5QY=
X-Gm-Gg: AZFdTZcfY2qWRJs8OVEvZjeDEJa8qllUhl4ZJKatBl+mTgZD3sZRKtLklKuVtt/Mz2j
	qmnzO+ioMFZycz5ZjvDIfNJeLI1tIBsXST/bmJ4t6QYgPp1ME8VkD22Zru9OOhVafw8yOj2Bkaj
	kJKdlP3ZXjKrmUR7mUi2b2kT9GcI+i6kIvaTtkscRu+CHyv+oOmIXZRgZoWKfuthYa3iWMkydGh
	1WgqZyPxAwh3kP0QBtNTNaQ9JBYZMrmdN7Rlsi1Vg5jVCR7W/JbZpIFLMGRqYaJfhQkFQ6GqdE4
	CdGnbECh+KC+Idf/Qy87ojjZNWSXXf0oVt3JAx872rua5S/oefbiCc4z0GsjQ6ea6/+VKRopXTV
	L+UEM+R3wh2suFfLlL8Q1bzIDx91/Z+QMvbi/NiJod0TDWKWMIp8tM4Gcn8ZaUiBWbPd9kyoBAJ
	6AdPsMPUC3Of5aQ7V6/KE=
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr21968548b3a.34.1798704335331;
        Thu, 31 Dec 2026 00:05:35 -0800 (PST)
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr21968530b3a.34.1798704334788;
        Thu, 31 Dec 2026 00:05:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v3 0/3] pinctrl: qcom: lpass-lpi: Keep the pins working across LPASS power collapse
Date: Thu, 31 Dec 2026 16:05:17 +0800
Message-ID: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfXxQQoGyKi8QqR
 pbFMvlY4T48R1ThKW3Y6p/hImoB2W6U5u71Vo/bU9ey4mbjDGFLNmE8VZQJaGCa1V2ZL3jRLib8
 NMxTmEeXsFr5QU4o7BZ5714KShxZ8y0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfXwcVr3n7MhC2Q
 BIIOijci0oFJHpIXL8/Q250TzE8p+LjXM6RGY3q51mI0BMpYNhLNzY2hZnUc78WViYpA8G3cqmu
 O9RiJ3+z3n3jSkzCUzm6hBvox6Da0XB/+JfXgThFLOz1FnsIuLGftC5/xvNtoRS2mW0MhDgvOcD
 N/BFEhUCFCX7fR9gZvicrphjHCRl+oDqJLXKmD7BGU/siN6z5TrauauFgHXgl5xQLSPtADDk4tG
 QXO/P3sJ1drR4ZmrdGccg0I6tpJTYcIMjnHwkQ1KPFlL8NCaXB2e8VVsBKWuiNV88VYrVVY9yFG
 olpO8/WrILlb4xPxmZkiWoCFbyU7GHO85dG6MEJEZJdbpJz2dswwfaDiHVmWBS2GPfNleFe+mQj
 1ehV94TjjLTvZoqi2Yeke0dqL7YOZs4cnrBB2BJFSigHhsVQD63Tzq0KkSrjIPC2WBOBl67Y62N
 e+4lrl/nEjFnyxRthEQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b360cd0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=F-0j-sgx9jLqWBsJ06cA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: bXVuFh0PYKBUSCgiOR8wWJ9y6Hs74xMF
X-Proofpoint-ORIG-GUID: bXVuFh0PYKBUSCgiOR8wWJ9y6Hs74xMF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x speaker amplifiers are LPASS LPI pins.
This series fixes two ways the speakers lose them.

Patch 1 keeps the LPASS clock votes while pins are in use. Since commit
b719ede389d8, the pin controller drops them whenever it is idle, and the
amplifiers are then found reset at the next SoundWire clock stop exit.
When enumerating them again fails, the speakers stay silent until the
next reboot.

Patch 2 fixes two places where the driver mixes up pin numbers and
group indices, which differ on SM4250. sashiko found them in the review
of v2 of patch 3, which builds on the fix.

Patch 3 restores the pin configuration after the LPASS is power
collapsed, which happens on every ADSP stop or restart.

Patches 1 and 2 are fixes for stable. Patch 1 needs d4a6257af491 and
55d571be69fa, which are in the pinctrl tree for v7.5, and lists them as
stable prerequisites.

Changes in v3:
- Combine "Keep the LPASS votes while pins are in use" and "Restore pin
  configuration after LPASS power collapse" into one series, with the
  former first as it is for stable
- Patch 1: no change since v2
- Patch 2: new
- Patch 3: address the sashiko review of v2
  - Depend on QCOM_RPROC_COMMON when it is enabled
  - Index the value copy by pin number, and look up the group of a pin
    instead of indexing the groups with it
  - Base register updates on the copy, and only update the slew rate
    field of the pin being configured
  - Restore the pins from the SSR notifier itself, resuming the pin
    controller if needed, instead of from a work item
  - Take the lock in runtime suspend, so that system sleep can't turn
    the clocks off under the SSR notifier
  - Make the commit message terser

Links to previous versions:
- Patch 1:
  v2: https://lore.kernel.org/r/20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com
  v1: https://lore.kernel.org/r/20261217034527.259113-1-shengchao.guo@oss.qualcomm.com
- Patch 3:
  v2: https://lore.kernel.org/r/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com
  v1: https://lore.kernel.org/r/20261214131721.52837-2-shengchao.guo@oss.qualcomm.com

Shawn Guo (3):
  pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
  pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
    collapse

 drivers/pinctrl/qcom/Kconfig             |   1 +
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 362 ++++++++++++++++++++---
 2 files changed, 329 insertions(+), 34 deletions(-)

-- 
2.47.3

