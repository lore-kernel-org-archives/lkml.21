Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678800;
	b=xlJEQmRrQKDea/6RnlUCgkOSE2+tkpX4xkN1LT9+Sw2TRpNfVGYDuGl5qhRnvc1mNf4p
	 b/ZO36YQ/5R40VYeTpv5O1XLecnBe6++QgBmOSBBp7sJynYGWZ5Lgp+pqdZZcTD2SRVYD
	 1oXwb5QF/876z3IOenuuywckA4+gNcEc1bQWlegB8w0FJSsm+rsirOujBjr7qJr9mlXuq
	 NpfeyFun4LAIvsaS9bsPYPyfzGOjqNZsJZWovOYiPr3J39cZmwRJtZJD3uJp6aXTa4d3z
	 W62gu/FaGWudAhD7O2WKuKkOJ7iw7/MM7EKa/fXmqeeLnrtpELz4V92ZaaGwQtGNDGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=JccOnSTxBokCN5uBSqkopqzjvBgDQ1E3AkUxmfxoH8xW2o04RVEcmd8+JkDqbE8OyLWh
	 rZ0zoOKwnLyMq4/cY5r4NKgTUQGpKiuZ18TV3nSqP6hNxsUoePmUqNnStI+uoEXmpJTAX
	 F+fxZo7nObCivWBJpH2FpWo1PTbn3qT947S+iyJDX1ImEkk7ezdiuE1Uf5WwGTESCwOwG
	 SsIQnQnikGHLbyfoJjrF4XyIth1HGjg8aIFeSUmAHtoI1Rz8Ox7RJADnZSpTeSXM4m2Hy
	 UivPkvc6rEX5oVwZhb5kCS3ficZS8aRDb58QbX8sERr7nXof+kp2hG81J6eqcMxuZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ok+jIe/Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C238E606A682
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C238E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ok+jIe/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ujYn1582365
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=Ok+jIe/YTuCcLJsA
	gXWM2upAofl05nKLMCv4eJPB+UGX6CTHvhpdsnq0pTzswirR50LG9ggKjmrgRsi6
	n8oWXoPV8L95CdNHFqNTLeXatdWLli7IaZOqxRVa5aCLgcReQZq9x8VdETl7zSJG
	EGsLp56BalAkKYnSj6NFKtkCiMsaxJZvy3mYziMoT+T9Opee4eAwRyx+SlG32abQ
	+rjZN1XuCmP1xK0N3IX1DwLK1LHYVsFMbsNSOOrQFRE2DLJnLYn6hXUbTlwLeu5u
	pf2eEViD7YRw9vfOi9vr3UE7SmRLZy1912PrOa6SUf17uUjlnFFxJN3LLioec0Gc
	V1WNYw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyguuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so583347785a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678798; x=1798283598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ayOeWbXHYm21FPQZ4a2uM+R+oRjCIQXFFYDTuds8vLV+Kfhr4yc4bkLYsj8f6Ys38+
         43Uv8K0a8TjJnVe+PkoPLIzLx6Ak52a/pNck6Bv/fNKJbZUnC63/T+gry7+km5Nraj7k
         ApVKh4EnUxjIcV3E4yJuqSpFjnVvfSX5H639I+s6Ti2Nvo1FUOxVIX25imSrJZ7zm3bn
         0tPQfJ8HHGJM1F0HHt8VKLzQabArJncTJ+P8nG8ZoqwBISD8dDcikzIS4rH/i1xECVRz
         vb3yQVFF5RDpOm57nKEA8zjIr50S2ND4rWhjFW6hu0U6YR6tmX1ACYkHMvvNuj4b+kVX
         RVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678798; x=1798283598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=l5soNiYIGT3drkgs3hvVyyI0X5qNL+uQI0l2kSLb3b5vhtGwr0vPMOZ6WZYu1TPGz4
         fsNksh4qxtjooDN1+IB1fpzJgyddngHsvsahYsJJnPNhkcoP75vCdqeov4I0k9g3R660
         cn6oDjOTo6oUfKNGlt8CKkxxUDhfawE1PjAf7t8Dgf0eGlRxYDnRQnNuZVTjtAYSPbq0
         5dCet2fCYpmse2HkNRYsg4DBMQmqSU26eYatymYTL39PcK0PGA2DGHVmi+uQmt7y+IjX
         +mfaSegx9M7LMcQSe54zMXVeoO7XU5CbT4zQKzctuz1o7+l8trodSIeooPh+qPNbKyez
         3t9g==
X-Forwarded-Encrypted: i=1; AL+hErEmNKblFU5spqe5PHguN36WyfDFbxZeN/cH3uiiuyU1ZWuOToFNn1Xb1H8BTqYC6RnbLn2cIgIrYgfI7qU=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGak78yX4Y05ryxYZxTWDOVdna9+GgTdMgwkJWzWByWP1vnzb
	vYxNK5+FqdF4piQ9h8U9jGlIkQ+2Naco5G0zgiRJYHpMggi8FXp7wlNH1dSbD0i/fkDQv900Qfe
	h+aSldsDHU+7lWpv6hEm6TIwbUF5Bzx/KZfWgu1P85x9JPU5lktdcvhDny4eddgVKEtI=
X-Gm-Gg: AZFdTZefBo4PFriY8UP7JinLX4GZhOPk7jfZVc2a+OEtZxuKpRJ6715+yzcQgfPF3iD
	VWHsx1n5FN5fBVrSfXVObFSMpDGrtyW8q68JH/+stxz7f4jQnAoL/SfFzMCj9kImDhrIdMLkOQG
	Bzy9V/CpbybQsKEnCo28w4HumtLDJROHjZAM6GJ7wRAIUUG0sy35Ob1kkN0INWcutzDNXS32f4W
	ruF6vOMnSajXli/GFFstHlbgqi8VGknKyODgucTpBoTfx6qPK7dqTyUY7xphvedmwNDMdnSe5Ha
	6zJWovME0xj1nEyrQKGw7E88r2k07Jhxkl91q5otjwBGM9iN8Fw6s7zoWBHsjLvVKnhxrKB7DOO
	/wDMxhvqNS6y4+H5E2Kb+PQEXIlYiCrFud5Mb1tKbiJ24/mPAeuTTk9MUTLlWAfXO73DR06kcUv
	0/XkKj5+C0U8Ha5IsntKdn6MmPy425rzWuCZ3HENxdunRWocmCimrLdgy5uJvGENcj6LjSbwnF
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150362185a.71.1797678798086;
        Sat, 19 Dec 2026 03:13:18 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150357985a.71.1797678797583;
        Sat, 19 Dec 2026 03:13:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:01 +0200
Subject: [PATCH v4 5/6] arm64: dts: qcom: sm8150: add MDSS reset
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
Message-Id: <20261219-sm8150-display-card-v4-5-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2h5tMY25nVsWrjrOtqebcYv3TZ+DR/rD2Dnkcx++a
 8l6+GFLJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmIuPJ/j9ioqPI6QQ2Nftf
 T6yiV2s7XHljxvcg+1jCfRUud/fyKIu+G0kzDa+9DF2quX7xQYmlrF0Flq9vTPNn11uqeLCO5dq
 q+aovQx6kh6TfX7IrVPw+kx3/v/tct356LFFhS9PznmCh9pZ19sd1nBPXBYkkax49sFwswkymtL
 UiL9A51pJPWyBiBrOUuPDHDPvjf2LCMhaF3BXc1Ft0ro9LS0950zfZY9I5JSozr35I9NtqUbRjc
 vppBz5fn6gLzypTF88z945x7bp4TOR4ycx7ri/3cHVPPv7XN+7SD78lESfiRKKq49a+XqJ8W3/p
 XqYz6u5hgYx8gjqhbtGGn12XTn9deaVQ5ZblzmORrf91AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzVy/TqtygM6a
 9IoRnrR7jdwAkDDMPATwtd9o75Pn/bwNoU+hro+ETPpa3ydeL0HiXyTbSjYTKtspufkIUpM7QT+
 f3I25Omy7digQebfEJQtoCrSD8x9sMg=
X-Proofpoint-GUID: _rQkbzSPr0tW2_-XRFht9MADU2_4GC2k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3MQViEZio4yH
 zr5YJe+lCSpJwgrlV0JvrJbZPqHGnCWpXpfLcfP1P86W7Fkyi1TGCE6RjjfWqeHh3bfk6kq1AWn
 ZVaNOiNT4UnmJ10nAo/b8UJkKJ2NS2tmfLum4kKMuh2/K/nfcxlg/RnVNT47xpcey9ygD4J7BZZ
 vFf5lZjHmXZSBaPzswLC6gbpM2gcPZT/XMzomqWq/bUtIeeb/2OSTPx1kxkfxSOmjVrNNTTX4gH
 ewooE78+nV4H+btVe9wZKd7h6v9v3U2Hox2LZAau+ZAGI5J8PfF2nZFYvZSEl3QZlKFITIlmnB1
 bK7TMuvQI+XQ/kvcoRdYy6QHuZgkz4yVOvbZdDFG0A08Y3EWY/rPI3NpalMmg2m9sBshLt/ENem
 7sF7QMXcsmFvQxx7r+9hDVM0BWo92x9tfoiRc9CX1QS/iGQjbLj26DN1mUcjcU6njkcpE22S98y
 8Kra2VdFLAzLrukbdcw==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b2666ce cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: _rQkbzSPr0tW2_-XRFht9MADU2_4GC2k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

