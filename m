Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315839;
	b=5nX6bHu1ExyKSvxrQ/drheEJP9fyUjRL49ejHKiCV3P58Zo9fML69VCSNYEZ9BtiKRRR
	 3dewmr97BlhQx8N/YS+2QCi/f7A2OaN3wgGwtJ8lYlTt27a9/KnX78M6+TNaSID8pur+L
	 ku1+lyCwpKlAK2XmDupm1nHN8Ge5x8ezveATxuyYJ8FWOcUVIpnbUvXMKcRkBjKDqPG7Z
	 pxxrPmiya10EIO6YZyr2q4qd3pMXY5kscZejxYaFtICBF9mciFxaZgS4I42njwO7Cy+4+
	 l3qjvFbUwlrnpJUbzvUhT99Xm+d95wJKsRCAeF50TgHkzYalNQbpqVXoERV3Bacxacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
	b=etugDRoWNR5z7VmJxrhY+aUQ4MEzwi7jTi3OLym8tAmYQS6/LWjdjSIlmoPmwPBO4YcH
	 9/7MJ7e6xHL0BXc+0XpMk/qvziQIZq8DGo2DYVpWg7mJDw53oz7cBQcrZLxLaXQRMoZMP
	 GhyITgwuBhxpqGeTEN9v30im9w7EOvT7qfLD4oy1KIXid+44CdW0Kq6kJ6i6TMP64DERw
	 yI2/uUtUsNJik08Wa8YuZEqD1n9HRq1C539TskvzmAzqti71hBukz0JepX59wKO6KOF+w
	 FKPiSmrQpLlb9XbbQUzgbG+jsvmkhwlSye++mfLUZqUAGo6A+2ch2sGFBSuEiIf5c1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yw6unzAC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD8A606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yw6unzAC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GNaT2932579
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PLr6FWhm8qu84lPW5OzRrD
	LvwgEC36Lc2Fu4ptYQi8Q=; b=gVy1eEccGITXHx42fdRbGyKi4xPK4T//2MN3lG
	s3sQtL163FaZDx8AuiFVH5sYQRXErAsUKyl5ppCPcDbu9oqh9t429N4JljXljGYL
	Y3QxSwqPLrp1VlvWdKKiiW7RgoGMBK+kCG889IjewT0L27DJ7KP46TTG1a4IYjjd
	jamtdD9IKhfe/zaAIyO2I4elo3D34kNs/iAKKSi8IhMWTbQqsPVPZJY35DOjPGI7
	HSO6zyCn7JOQdaDfbaoZg0xlPvlrm9pnNmV97jlzbdmn8+1KN/CRe11YsO21tyM9
	iaYdTtmugW4CDlnK7suvJVOjxoxM1SCde+IGWChfnWMlDRlg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50kg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so533375b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315837; x=1797920637; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=Yw6unzACQHaHlt4v/fkJ6Rfcl1XTxBFaDOzGyYxvqwfx0oqmQFMLch5/eInyYy1mHU
         27WvkRCHLOYXebLREukW8T87C2UrCNOzXnPDd22tRYXJ30eZbMv7PqSQyr1dQLekdF9l
         f3V/ORtQTQ8Tr/i1mumqE7CC7bBN+c52s/7ZWnEuDRYSPBGbgZc5QXoaqBgzYjB3wY0S
         6pby8EDJ7d1XCdrBxZpClPxSwnODs4m76DFyF7YfPbHBv0p0mnzHWIhJ5w0TRY52hZlC
         bx8bPGYEfSATCLaRjcFB+/1ck/bZ/tEBh11IyFYH0+LCIx3d9N3vAvagSQrC0zbzXnpS
         thog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315837; x=1797920637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=oihjjQ5AdMdniLfVn9EVZQn8T1PhQo7Vh9Rir96181/5E6D28GTKiaJq0q7FAq4Occ
         pZAK/mXxwTJtggTKyuW3Ig3oCfSCfBIcZYwJAFTeYKyA0MJ9p62XxnqjQ9piOUW7trzC
         xIJ/OOmTUuQR09BZcOQF3DPjv5xpn9hNHvM1uRzIb27G+lPQHYTK69g3vYYBZ2X5yo9e
         Nlfmeozz/hlzQAC6bcYerfDOiuwJjEuSRsVlqUsyNTJxod4FsJf4mMRIBLFuva8P+EkE
         8MAIG75alY72GvIi2ad6BqS8yg/rVp9pmkIW9VzaQSVpJVGIMs7HPwGvEm2HrESVgz32
         NKHA==
X-Forwarded-Encrypted: i=1; AL+hErGEk9feHmLe0TGBQOxbhZY0b2yNH1kLlRGs6VF4LfOUn6wFFHv/6W26paDofNa0qxIHNK2rNddge0BIw0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+BWTU5rbQ3Q1arwnZqQUjtnZuC1UZgsYVTYwOZWXHVwu+We3c
	NW09MjLw3lfzT8xqQQAmWa5OzYXm7potVu79pwPI/2msdKMIVzF8YZqJ6HRi/ugw3ASgCOBMDMH
	Hz9fhVDCIG8QxLeXNnBAb51CYsyO6hqKm0As1PGHf6gGfBTiafRuCDe+hJb/Yp2g8EMk=
X-Gm-Gg: AZFdTZfYepmDFgvCoUyUZQlk2w6uGjCcaHjj2znYeI/42vdmDcWqOk9q6pIlUr/JUJV
	kyiTEnfIkUbW1OXI4ESaKFQ7s/1cuMY3Tc2mTrd/zFkbBEwJoRUh1L6cKBujt+a24xPOzL527sL
	t8TEnC2+slcc867Exr6b3R1dE2teUaF+bfI/7UwdgIkf6ThAEEjNihnJxhjVC5J/E+19dpJOJsV
	VDGmsKFoQgFBr+nIRgbn1jO7xsRqVeDe7fLFENVOjFFjzczhTSXBeO0cEvSm8zsflxTJfTvsmBI
	sdTjYOaCRh+qUD4c8FzOOU7unHHQ5UJW7Y+zKXlI+MsngU0lbUzq4L+kdxqvYk16IlKoD7MLOmx
	nT3E8Ttg+a7R1X7Mm8GpIbvcC1bfUINFbErxG//J5jqE+jTK+8S9Qbau0nSNS7xAKN3FqZV8+Fs
	mrYUY=
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261540a91.62.1797315836369;
        Mon, 14 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261530a91.62.1797315835817;
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Enable Ethernet on Talos (QCS615)
Date: Tue, 15 Dec 2026 11:53:36 +0530
Message-Id: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOjcIGsC/y2PTY7CMBSDr1JlTUb5J2HFPRCq0uSFZkELSagYo
 d59Hu0sLdn+7A+pUDJUcuo+pMCSa54nFPrQkTD66QY0R9REMKGZ5ZI+QzVc99BG6kA4JbRJjku
 CgUeBlN9b2eWKevAV6FD8FMZvBUb62Oq/s8DzhbS223dvmO/33E5dVNxFY4XQx4jMZMJw9MKCE
 oPUkUFMykcmLflSxlzbXH63BwvfyraxXHCKuH4fTBdJGU1eKWecZtH6M/JDnsIPUsl1Xdc/+kC
 eYAwBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1901;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=qVscrbl4QZ+bGbUJT6Su4ooBmF06J3FXdn8oguR94YQ=;
 b=K2G6J/3JfJ00ZrMmKYPmnK4vlfoHL4r/ipiLKDCon2NvmEeY2jeYdvNslkX3kActPWB8n1osH
 EzsFNbiAIKeDgcarhHTeRO0mudfTQi0U3Y6nczmmM5p9mFOKax+e+0v
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20dcfd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xtxNgdcHervOl6XVkLYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+1ZllgM2HxdE
 gZrWCMNW7PDPhcTfUTaKIA8LFDO5Pf0875vtOkxibTgnGduK1gPcFxbhqFEBeU/5qMPuItgfKKn
 kBDYNt767CjwUk0C5ccBuC86//cg9FeF71u+VoANqxu7VmGdo2DEOg++/OjX8t4dj2ggLs7K9ue
 jY1KwcnRVyVj9cuhrft8tAWXiSGcZIQagDKTIG0tjg0oqmlMoaloiUXPhT0czWb6uRBgJvAl6ud
 im7wMP7d4GRDj8VFXdDx+uqtzhCvqRK7XKrEp2gwUjSuYWi5L64Mzn15umsbnsHaU1rTtoc2tbe
 pe+neACTV9Y5GsFu9l6lsqaG3/f/g4WpOWpoeAnNa2copsqjgfXwOuuvCMNKQHBRsTokkp8HIPQ
 i1ZdjkEGoZZ6Xakf5ilMpxHNCSFjDOLJZ865mcdhoOtQMp0FIjzBZnIzTZxY/EaEXgL1F+2t5AE
 DG7iUEdFAYcz4cPsO7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX1mKjOYzq0rSa
 JhCLMDALxndLUtrPcuOdxbHcSFh2c5AFP+RBM90+tZlewHoj9iUZxMFCwLdvEes6aTg4y6iNt8H
 rcKv2J8tprQ/dvrsgVo33wpakJGq7cQ=
X-Proofpoint-ORIG-GUID: z0AWHrCuuwyKStH_hKSYT2OfBP2hZW0t
X-Proofpoint-GUID: z0AWHrCuuwyKStH_hKSYT2OfBP2hZW0t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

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

 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 +++++++++++++++++
 arch/arm64/boot/dts/qcom/talos-evk.dts   | 43 ++++++++++++++++
 arch/arm64/boot/dts/qcom/talos.dtsi      | 88 ++++++++++++++++++++++++++++++++
 3 files changed, 179 insertions(+)
---
base-commit: d419d682257d813f6cb7a28e42b35d0edf4ad038
change-id: 20250813-qcs615_eth-9e294256f913

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

