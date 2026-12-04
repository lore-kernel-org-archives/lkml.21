Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427424;
	b=GIw15tnaL96caScrLdXgPW2MGAv13bnQVXK2pUzA93yIfDhJt/ncLEkgkw0p4Pe6JEJe
	 VrrFPUjAx3FqKNT8YT5UoQEY6OgOFbpb4K4P/XhgwVfrHcnJ5eQt1wsWJYqn1kz8kC/gs
	 rOQbshpXsoG7/6q0IZTLzNgMZlQS9awVKVPS0LQeOjf6sTDnhfVMJ3JKLnDw9ZKeY3MCq
	 KMa2uhK3On7ypfvivopbaB+If4RBlporKWsX/OdO/yhblUD9pxWySTntmrZ0MpxsKhW2a
	 /WXEE4fzBUT46aqHnlbLiVZhNvTNXDFvrC37bNZMYmsLj+a+27nAqLTNdBxa09739Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=92vMcCIHaP1EDGToZtbBNPL1V0ptbBNgL7c2qkSN5GM=;
	b=NStERy1I/2oMHfLqUTlKwWc53Ldr6BduC6Z4lJD1pOsf7d4NK9WAmRBF/lT78Rbl4gPh
	 h4G/bA/uEU1zyf3gvCHSsshn1kjDyOFD+2xcFjpf1FoHxASI1hmB3lsUeV45dn8FiQfKT
	 Zfi2OU2YMQprnS7e3LOt9IQPNwJvxQfeSIEGHHuqj2BdxdFxI/KNfQwPn/qzxVi5J2/sM
	 XDQECNUDEgD4ndTKfoTCKHW1bPUl0OpwZyE4uZHkSvHSnwrHueurFSnc1czQ2zmoIOvWA
	 WNDicAt+WTXjb80f+1TGfKm2rVdoRC58l3006glsbQsBWLhWJExaJkLQRE8WMi7PXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUUIZalg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59CD60A2623;
	Fri,  4 Dec 2026 23:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUUIZalg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0311F00936;
	Fri,  4 Dec 2026 23:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427424;
	bh=92vMcCIHaP1EDGToZtbBNPL1V0ptbBNgL7c2qkSN5GM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eUUIZalgbskd3I81/g97SXQv+x18mVr70CSO2E4mSjSHGmCMadiyY/1R2lRJwBqri
	 NNXFc0yGQmrlail6DnXQQziKth8gxNlJhBpRiM+xig1cl0IcHy40M087e/CkTtKVs9
	 cO5om+/YgZjpc5EDMVXG+yUM0YlDGuTrvyrrY27GFUqzf0FERCUoFH/jiZ+l3q12/D
	 ENYLlatREfC6n6AAeBkpwZh7xIsYKDoAvdzAcapYjDAw4vWCQfYcFlbnI7hljts870
	 K5I9H1OsiqkDZgk+pwV/k0efLQq3CtCldH7jkb2JChhIn42qUAP+hEG7NEhT7Pa3vw
	 gBvVXi8Yph23w==
From: Bjorn Andersson <andersson@kernel.org>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Maxim Storetvedt <mstoretv@cern.ch>
Cc: lkml@antheas.dev,
	marcus@nazgul.ch,
	marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abel.vesa@oss.qualcomm.com,
	johan@kernel.org,
	konradybcio@kernel.org,
	kirill@korins.ky
Subject: Re: (subset) [PATCH v9 0/3] Add initial DTS for Samsung Galaxy Book4 Edge
Date: Fri,  4 Dec 2026 17:36:22 -0600
Message-ID: <179642739300.1649732.12686872861267546062.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122184337.6551-1-mstoretv@cern.ch>
References: <20261122184337.6551-1-mstoretv@cern.ch>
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


On Sun, 22 Nov 2026 19:43:17 +0100, Maxim Storetvedt wrote:
> This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
> Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.
> 
> It continues the earlier patch series started by Marcus Glocker, and the
> previously submitted v8 [1].
> 
> Supported:
> - Keyboard
> - Touchpad
> - USB C (as init by firmware only)
> - USB A (on 16 inch)
> - Display
> - HDMI
> - WiFi
> - Bluetooth
> - ADSP / CDSP
> - GPU
> - UFS
> - Suspend
> - Touchscreen
> 
> [...]

Applied, thanks!

[2/3] firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge
      commit: b1e89add14cb737362e6ad117544495d73d71af1

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
