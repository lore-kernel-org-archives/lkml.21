Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420408;
	b=VDk+00eOoliLDgOGmBmMLBpV2WSZVJkOG54kIaMXFcE2JFjhaLrlrI/kDOWj3umdgnBB
	 K1t808PgIvt74sV8O9PLAhHWqk9huZntQhgs4+x70fJR/ABNlYSknbiqeTGTpdebEswMk
	 f0nx6M7e1pXd2A8zQOUCdmIEaD0S1AUkOwxF4RRXyVb3GwhLgCApmVODSt6Hq7Ela9lBT
	 b4MOa4OxWzoq/FU7xJap0Uq2C54ooQenULK7pn3pLBdy47YXtt92NSfm1JhZCrYEBL2Zc
	 0W0sYtyn6zUzVb24KXF1dwXezT/1osopIyhcdzuM8Gvq7h3Nt6X/AQuVK2SkDMWNpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=seFg0LyS6rXjOS5dpNhm9P3LMQDc8yR75JvxbaJiiIk=;
	b=KFvSdPIErP3WuDtTiR8MvYqeeyHLGaI4HQ1sW08YGkpTZPmCBbx/KhsV8FSgfdcfPrEm
	 yW1To0fPzjit4HgBCpOqKRY1vO2K0sXeAx4XwpXZcPL72O4NF33HwRADPr0mDnvCS8zY4
	 C2bFyjb0b7bxLCIE3F7+gwWnQZfiV4SXFK4KM9+jDp1Uc7PaS1EpcSX9eK2NDlGGL6OtF
	 DxYbGEvOazV1fXQ8DYV5AoQTs7UoPIXiuE59gvVDE4SJ/VFz8tf0HuRS4TWvMhvPY1MsS
	 HvspfgSKZL/Szbo23Mleevvf6qyC7QaiiI0xJxPrmHi/V59PB153LE8CwPCFY1o0Bpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIyjJ4vf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD00606A33A;
	Fri,  4 Dec 2026 21:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIyjJ4vf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815FB1F00A06;
	Fri,  4 Dec 2026 21:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420408;
	bh=seFg0LyS6rXjOS5dpNhm9P3LMQDc8yR75JvxbaJiiIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIyjJ4vfAgLJ/1VtFPxzebbyLHuomdOugVhcMUhvyHWAz3V01GoF1otBkf4QAg9dL
	 R7dk8u/ZpmrtYoDB+ouvnISuZtyoZfK+HBJOU7cH6yNY4XSPjk0KmX2Qqrtf9MlRjj
	 14BdSzpdblgQUbwzK5rKngacSH9//++UnYhUUC7dOLG4dOMg+EPZZEAIPsbIuy88ob
	 xSf8pWZFPqE33IQxBJunpnRSBCMGnmbZIpMOpmGxSFuf0KZmwTJzRH7nxko76GKqxk
	 2taS/O/it7O6vA57T3CqEs4lgjAhwC4atqr9SCaRvvy6hX9h2OBumQVMJVcoZ/BLZ9
	 IvA0PSwgXNWqQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mahadevan P <mahadevan.p@oss.qualcomm.com>,
	Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux for DP alt mode
Date: Fri,  4 Dec 2026 15:39:35 -0600
Message-ID: <179642032030.1328189.15721121593787256355.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-eliza-wcd-mux-fix-v2-1-ce7eedf47bb3@oss.qualcomm.com>
References: <20261112-eliza-wcd-mux-fix-v2-1-ce7eedf47bb3@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 15:48:21 +0530, Balaji Kalkonda wrote:
> The WCD9390 USB-SS mux routes the AUX/SBU lines between the USB-C
> connector and the DP PHY, but eliza-mtp lacks the devicetree node for
> it. Without a physical path for AUX, every DPCD probe times out and
> the display never comes up:
> 
>   msm_dpu ae01000.display-controller: [drm:drm_dp_dpcd_probe [drm_display_helper]] dpu_dp_aux: 0x00102 AUX -> (ret=-110)
>   msm_dpu ae01000.display-controller: [drm:msm_dp_bridge_hpd_notify [msm]] type=10 link hpd_link_status=0x0, status=2
>   [drm:msm_dp_bridge_detect [msm]] failed to read caps
>   [drm:msm_dp_bridge_detect [msm]] aux not connected
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux for DP alt mode
      commit: a9e0b6d124247f3096696d79ecd3a4ed09c39068

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
