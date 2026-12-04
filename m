Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427418;
	b=WRFiDZiBp0S2XM5pJ28u/qlhWxP/06vrbIBfCehVEp2MLLUP6qw+bQC/wmDEWyxaIv9o
	 rCghUYKPc5IwdA9DIeNFTl9Xl65tSstUZubynQkrZidJWMDeOHjc8Spwc05VRzJZJxsVj
	 apGW/k/585KKjk1KDgekE3OKorgw4GwWkTE55FYBK9NYLniN4ygMkwin79FYY4Tq8/agn
	 TE/sVbkEwMzll3EJS0afOTYiWUcHfo1wNnoeTPlf0BOU4UFnZMFCmpbl9+Sy84OHDqe1s
	 TxrMItwChjoRTdzq3jvY+78ojlv0wFF9I9DnDa58aYquwMDPkXUBA/JnsicfYPBD6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=l5rvhbDw/AGbnA+ccZdcO9eKjQNT36plP1Y63u+XyHE=;
	b=Y0p4992FjoqXmDhA71U6Oz4Y0wmC25T3s8HWxpCkPQYzZmx7/gkMpj67ImJzZeNSvPPT
	 S0ZlCRKC/M55jMpWv8y7A2idENOrT3XdjbyvDl65cP856vXlWhsYBuPYc780N03Ndbe0j
	 wS2wmzU2E7Yi6zZ68Y4ajy3gPp4HQ1qGY0lHUyPhnRj2iCzxlrtpZc/NH+NKV0T9VLRIY
	 Hw7sfUKveFmB6MbwEyIciZbtB/Amr3gLvbRk9QOnyMJMYCAvTJnb59+wihj+YVJyXUSyD
	 7qCjITz2S58IAFQ78n7MpOZxeSzb62YbiBEmE6qXEYzFHYOa9+7K3/qovw2G0ka/cCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa6f10Ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486DA60A260C;
	Fri,  4 Dec 2026 23:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa6f10Ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7141F0093B;
	Fri,  4 Dec 2026 23:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427418;
	bh=l5rvhbDw/AGbnA+ccZdcO9eKjQNT36plP1Y63u+XyHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pa6f10AgZ3BvUCFnKAy6e1CZg3bEBaFVdLc+dUPaxtC2s1kygQ7r50YdQr+lBvP08
	 pg6vn74NQfOS8rWQK8PbOfHIsB9qPTHwIFmBIFiS+ipON//Q/g0fEPA8wIHfP/oX0t
	 ZFn+5/Ct/ZYVizXZbZQm5T0JGRsSJKKQXOZb1GeaqGudrJob78OQhq0y+UyzlAhbYx
	 IHMbX7Lo7Y3HucutGJOxK8URIpn7v1/HZ2u0Dsv3CLLxwIUE5C8BULMPndh3AkuqiL
	 7jsQw66kXrDPleW9zn8uLu7YEYwGBAdk0byDIq3m/b/g8/dTtIZWm520bZzeS8wVLa
	 5AIm5IerRL0gQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: Re: [PATCH v2] soc: qcom: pmic_glink_altmode: Disable TBT/USB4 negotiation for now
Date: Fri,  4 Dec 2026 17:36:16 -0600
Message-ID: <179642739332.1649732.16050027448183631852.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-topic-pga_nousb4_glymur-v2-1-a240dfb2331f@oss.qualcomm.com>
References: <20261130-topic-pga_nousb4_glymur-v2-1-a240dfb2331f@oss.qualcomm.com>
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


On Mon, 30 Nov 2026 16:46:04 +0100, Konrad Dybcio wrote:
> Some platforms (like Glymur) accept a versioned flavor of PAN_EN,
> allowing to specify a parameter that denotes the OS type, which
> influences Type-C capabilities. In particular, there's a setting for an
> installer image (which implicitly doesn't ship all the required
> drivers) which disables TBT/USB4 negotiation to let the connected
> devices fall back to USB3/DP mode cleanly.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: pmic_glink_altmode: Disable TBT/USB4 negotiation for now
      commit: b66da7456771d56918082a482deb8a162c93331e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
