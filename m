Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612788;
	b=tWRcnWLfkSfeaTcXIhlH5b2c0pPRAXwWSZN95OvD1gqvP5VfMZkuyDxrCD8Bv0+OdXTB
	 lGh4FqgoOoNDNrQWmkz7A9J80oxuTIxsmktJ2wEzYdf0f6VlTwUB9moalE+bsjfUP7n33
	 rdiAlpoElipBzVv2x7lwP128pFP19bsdU8qYHt82nv0h+UbuKTAG31jcbTMce0ZDWQ2tk
	 HSsfUwh+5uQcjPkkDyLxkaIbpfYyy6ugk8spoJhz6jwpMVXAed3KVVfU3Y5Oa+MjEMepf
	 Q00mLLwYjnN9Ovr2AKu4QIljrRZvuEd+AJFT+SYFtdrkftccBJq7ekRi49PBQo4vDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
	b=kxB18B/qYup94YiKgNLJGbxeQ/rxDFaexDra9UO4I543vwtoVNEoBPEuTv560hxRNYC0
	 iejgOYJFCNVZzfZxZqqOksPR8u3+32sZduiDqBD+8eo+RZy/e0VqmY+4NKj2nvHnnKKGx
	 1eBRw9q8jS+r0IJn+LYgqs5n3vaVx8djKrVQq7uO2Avdi4cogYmXblBR/9OTv08Xz/LnL
	 YQpLHqtI/VSPLo/D+U6p/iNn0k2AP8jngVwnCIicBwarajRHU4Y5nPDLC3NIkQN0um2CV
	 lN1BWn4nXn3XSDzKULJJAIx0jebI0iwgbEWZOXsTChXzZkrvZ039Hw61ba4AVIKTrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJilAB6R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVyZTphR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A57606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A57606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJilAB6R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVyZTphR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFuB7M3816668
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xy/YE69o4G8yJwDFOwHoCA
	x9DfKL9UgLSMtfLb9GAy0=; b=OJilAB6RilP3NS3SP6BXpI8Pb9TUZXtWg4E+pW
	te4Qp7mmojIpUme+DZQBxxxdaLnu4XE2i9vf0qXIpAnBAwKtbUUmhBQz073hoSKp
	tInO9GvkcA5muarFJWcl6PVFOdM6z/FJhQGb7r9Wjmo/Ietg7FdQ4dt/ngSAjbrX
	dW8omeB0Rf8RH1PlKp0gI+wU/qcgMTOZHpog9zO+FZ/D9xtKATJjfHO6oR1Ofpli
	EWw5sjG08IJBI/aRSMIby+rc5+sVAq1BryVNbtiwNtFP1428mCIq3C4KZn5vE0vR
	/bI0EDMHS+uJN4mowCCn9ODUUOyzonE+3wVYD21qQ9WKzTsw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryhm5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:53:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1568282a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612785; x=1798217585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
        b=JVyZTphRJPxLXhN3IrEPaP9u7DtzqrSYLWIUgMOB3PQmY2yL3eCIDmK9TkIzytMHA8
         Gld4skUe0UGr8uOd6eetZp0Bylo8ivABus50xtR0yiFxR9Deh0bgzz9ClYQ/fLzykEOv
         Xyj1sXMjCqDiHDYWx7nkLyVB4S1InFvC+MFwt06yfq3Y7+mDgMpyp3D+O40h87lmJsr4
         rihY8dY9J0pzJUKfWZe70Qe908q2WrYZH3gmPa5eJkMJXZc9GsbA+E4MUgvLUxu56601
         hn+6oIDEdvlUTb/gpcHlT+pQk3kV0Q276gP+VLlxMwjJTgb5Al/k/4/PJ+1OHG3hL91k
         1dsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612785; x=1798217585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
        b=IJwNc8TAVxMJxkgR+cOwJye0jum3TiV5aHRKPebJoKJJyG19RDWdjB6p3qjAZjTwGD
         K1f8a+WzFGxjTfugkEU6Dx1SAGLas5xziDTW6R3pf32LNZ6oE+wdwWgdxm9Co2fdIn0p
         32LOnKDMUxhPLP5TmRp4dbSVpB4j/JQCm60hiDZzsc5U12nZ6ieaCRzwKXE3ko8k6sXh
         g7uuBe2LdyYIckkg8KQr3jbSP4gRh7tqSn8/6rfSHvBXUSNQhsEV42iF/xaKklrL3EMe
         iUuzXFzwMIxlscmArCDjBpJOyyvuwnrhk/f/r+oNkDg2CMkEcZ4MOnPWsW7GehBEBmzT
         EyuA==
X-Forwarded-Encrypted: i=1; AL+hErF31akjqG76Tq414qY8I493fnmoV+zHrS5CMD6blddgmrJfKNIua66Wi65rYXwt22O0hHzYqzVezwSHz7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uExXDvQ2bDyTTV8m4zc6WInWkqm8JbgluH1uBqdJ40NQB1Bra7r
	GcNoBVoYAMDG/EmnpbRGMgrRlRTYmx5WNC6Ze7xI/h7l9tuUQ89APyBQ+4fNU4dv1XjdIKJxLo4
	9+Lqn3zDgOJXmMdcfa9vKUpsA9jUzIZE57aODmi8XrxfLsOPz935arzAmvqE06hZPCqs=
X-Gm-Gg: AZFdTZdeebnmExwHhLigShCzo8ChAyEsbU0vOwPpogM6rBupN9PQoFvW6MYSBGgWDIB
	nHkrnbCBFO4KLfsP/xkZVyzngzpDE0C8EVZWSIg2LE45Fu48dGU0rh9ZRS0noVAm57Lvvhl4pD6
	DX7KbbFcIN1L1L1MOov7Xi+WaA2ual/pAZ/xz9mxVnSpp+EgcAoeinjpvFLFlGoVxSTrxpVu90S
	uyyPUMmyC5InsjjwzOJNQNZbVO1dfVAQGD2MlY0DtqUpu+F5aGMe2Q722zPRbCrySx7u5BIc3wN
	GuOKaYQbCHt2+qG0Xv7qYrS5LO15h6GLaIz7aN9JCKMxzHfn/DP3i4X0vlWZ2WFDcNk78QFxgz2
	4GkPc5oOO9J13yNkJvO+TSolPBb4VWr6YFAoPvr7HtDatrE6JOTiRQIc+QCu8eJGg9/1kw/ydw6
	npilEZE3InfxwYlA==
X-Received: by 2002:a17:90b:48c9:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b98f5dba30mr2520682a91.9.1797612784790;
        Fri, 18 Dec 2026 08:53:04 -0800 (PST)
X-Received: by 2002:a17:90b:48c9:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b98f5dba30mr2520649a91.9.1797612784167;
        Fri, 18 Dec 2026 08:53:04 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:03 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Enable Ethernet on Talos (QCS615)
Date: Fri, 18 Dec 2026 22:22:48 +0530
Message-Id: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOBkJWsC/02PzWrDMBCEXyXoXAVpLSlSTnmPUox+1rWgsWvJM
 S3B79613UKPAzPzzTxZxZKxsuvpyQouueZxIGFeTiz2fnhHnhNpBgK0sLLhU6xG6hbnnjsEp0C
 bzsmGUeCzYJe/9rLXN9LBV+Sh+CH2WwVF2jTXX2fB6UG0+bAf3jje73m+npKSLhkLoC+JmJ2J4
 eLBooLQ6CQwdcon0Vi2Ufpc57F87w8WuZftYyVITrj2GMyXhgveeaWccVok62/Ej3mIZ6LuRYv
 +CxvK6v9PF01hZ42RFkIAlW5jrefp4T+2yUfDuq4/927EV04BAAA=
X-Change-ID: 20250813-qcs615_eth-9e294256f913
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=2251;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=B3OagW8J+bgJi+8FWudlGhTEHVnplOrwXSWwpk7iUFs=;
 b=h0qTqWTdfxYLIJp7XbJYyKPHSsMBSON2KfH9aCq97gMXoKst77C43HFByZsdDdVe9Cm0L2GiW
 ZeqtfJHBVMRC/s/dBF1p4IAiGZjRcCoqjOcp+DhKm5sAVT97be6c3Px
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: Yldn2xf1ximwfTrjvhHkrvwJJEwu0LoJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX8dzl1VGAgYWr
 Yybw8UWtz38Ew/iOiZ6eX8ofhvBDnhn2xHKE78vY1+ykEwji91bhfsnC2dlnUZxVwzYkLY34eDi
 IcZGVl9Wv2fcYDc//MD1sKcpxxel4LH5cndxrBOU8EdAY4fU7TVWBF4Jk44G6rikQYRqo9vNTWU
 IRSJ1xdkhAR00o+l3mV9yhn5pgaT2UWOQDHM4UTyDvPBp13BaAsqszRHfqD5PWmghU2wko9Fn1Y
 EgwKCOiVOA53oYVGeivgy4XET0eUsJ2S2Y0SEAaZbZz0eZR1VJz9pl05FoH7n1Ci6S12MLIMoeX
 KE73qgSNOSIY0DfU6++1c+xoUCUwl7X+4aSYc3vVj1T4n5J0k1yy8FJg20HJHPfSV626hUj2PzN
 xwWklvgqctI70PdyRUcoihpcBsPi6B9XMxfbOeFviVrCt7SW14eR0DCKw1nId2KcREXnJZij+94
 yZv8IbemMPnnQcwE/9g==
X-Proofpoint-ORIG-GUID: Yldn2xf1ximwfTrjvhHkrvwJJEwu0LoJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX5sdoJ1eGvD/4
 6dPMk7PePPtArnDc9XLZR4yWaTWX5/Wu1rFxxV3OQJNYxDn7pBeG69NvrbYWWxd0HP76BkVweKi
 XkWTwOvD1CJL6IPSLgvMQqUNtXbbSqg=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b2564f1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3SpMWZbDYxL52N2IT2EA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

Hi,

This series revives and simplifies an old series to enable Ethernet on
Talos. Talos is capable of operating in proper RGMII-ID mode (with just
PHY-side delays). Therefore, the driver changes have been dropped and
only the DTS changes to enable it remain.

The bindings to document "qcs615-ethqos" are already present in the
Kernel tree.

An additional patch (patch 3) enables Ethernet on one more Talos
derivative board - the Talos EVK board (IQ-615 EVK). The first two
patches retain the original authorship.

Changes in v6:
 - Move PHY interrupt/reset pinctrl states to the PHY nodes on both
   boards: Konrad.
 - Sort board Ethernet pinctrl states roughly by GPIO index: Konrad.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHYs on both boards.
 - Link to v5: https://lore.kernel.org/all/20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com/

Changes in v5:
 - Drop driver changes and just keep the DTS changes.
 - Changes made for sm6150.dtsi have been rebased to talos.dtsi, since
   the file was renamed after v4.
 - Moved the common pinctrl and MTL queue setup to talos.dtsi.
 - Tightened some commit messages, and formatting fixes (alphabetical
   ordering, property and property-names separated by a newline).
 - Use level-low PHY interrupt rather than edge-falling: Andrew.
 - Dropped Konrad's Reviewed-by tags since a lot of time has passed, and
   many things have changed.
 - Added an additional patch to enable ethernet on the Talos EVK board.
 - Link to v4: https://lore.kernel.org/all/20250819-qcs615_eth-v4-0-5050ed3402cb@oss.qualcomm.com/

---
Mohd Ayaan Anwar (1):
      arm64: dts: qcom: talos-evk: enable ethernet node

Yijie Yang (2):
      arm64: dts: qcom: talos: add ethernet controller
      arm64: dts: qcom: qcs615-ride: enable ethernet node

 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 50 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/talos-evk.dts   | 45 ++++++++++++++++
 arch/arm64/boot/dts/qcom/talos.dtsi      | 88 ++++++++++++++++++++++++++++++++
 3 files changed, 183 insertions(+)
---
base-commit: d419d682257d813f6cb7a28e42b35d0edf4ad038
change-id: 20250813-qcs615_eth-9e294256f913

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

