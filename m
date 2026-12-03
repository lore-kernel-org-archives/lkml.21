Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269742;
	b=X3PwwAxgE9tuVXSPmsOiWyEYkfFkT4SturgCS6Fk2UtEocQMbGOYXTzgz7QVB38xA2ap
	 +JQnop5tLXgWj0thIuZ+7VW90elmdfnRykV1SSnx7/NwW/rgOPLogmRC9PQthUDC1sR7U
	 ARKaE3TAqcIjBL+dpmgfNjo2xhai6vqQPx8C7gOYqkc1REp5iHK/tjcRX6WIAm+TffM68
	 2z0LSMqrvroJ4nIvhCNA9dh0XZjSMxv4LVtGhkoj69ojDv7i0WKZdBXqezHVJdRqtWKt7
	 Yls3NXrdBpZSORPSAVRkzBJD9M8vwJkNBMzNF4SQphEV6RG00O238DUK0BajeTdhedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=11CXH9gLpLOXCP4czHRdgdlW4mbYQ8HEzLny5dbHoUM=;
	b=XpWEt/6JfgSXPhnWbztSm6lrpW766DJ7WfJk68BMu6ys6t5vmfpKQG+URgTu8iqP5fct
	 bTkLaJl9Wn3h+IuXLowr7EVBWbfQi2gCf0F+gVz3sO7dNFE1lulfpcBU5Tdz/EtBJxOb4
	 AO9py+qoZ0fUZ8e4WRCihyFEcRchHfPcerTEfZWktPOS61g/IuZ9iYXJ7HXhjBXGJXsRq
	 t8h1To+qoJpWbAdFXHN6uito54fnzb+112vx8tHutBSH7RAqtVM2BGGb5itYUVnQoskly
	 9HhBfPmtwMYyXe7hVt9lwUPBGnkC3c0YaQ3psHSEm0hmVU65rwV19tGG+bPDoiNAirw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3osXWf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80484606A68C;
	Thu,  3 Dec 2026 03:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3osXWf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7B41F008A0;
	Thu,  3 Dec 2026 03:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269742;
	bh=11CXH9gLpLOXCP4czHRdgdlW4mbYQ8HEzLny5dbHoUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3osXWf6Gasr0SsBs5DZFkyOg4qvq0oSAyndzuVnkgEHNL0vNXgviaOGiXra9GAaJ
	 vrHBmO0cruO6dcaYAV4RTcB5Q5XCsvfFmzJ/G8wZ3/UIxYYFW5dhMdYRW8N2r8U7oq
	 jjDTmYzfE+LsCVesBlCu95o8N19K5Abn/T62NkCfCEq8QUd2pXNYCi1C5VpAgbEP3Q
	 sgf6Jc5TaHwT27TIC5LzaXTvYE9POpXBdohDjqyy0bprB5RTBgaRc0RB0cYKCcRhe5
	 a86pVfh3PO/34bCPAPFuvTN0YkKbmSANzZ4WqLqoVbmyjHB3ACdX8zIrJligOud5Qs
	 /iaHlcSBxxauQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Hrishabh Rajput <hrishabh.rajput@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firmware: qcom: scm: Detect Gunyah by Qualcomm's hypervisor UID too
Date: Wed,  2 Dec 2026 21:48:31 -0600
Message-ID: <179626972597.564856.9544085107523676971.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109-qcom-scm-gunyah-uid-v1-1-2776343f9a3b@gmail.com>
References: <20261109-qcom-scm-gunyah-uid-v1-1-2776343f9a3b@gmail.com>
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


On Mon, 09 Nov 2026 00:30:23 +0000, Stanislav Aleksandrov wrote:
> qcom_scm registers the Gunyah watchdog only when the hypervisor reports
> the Gunyah UID. On the Samsung Galaxy XR (Qualcomm Halliday), Gunyah
> reports Qualcomm's hypervisor UID instead, so gunyah_wdt never probes
> there, and no other watchdog is available.
> 
> Accept Qualcomm's hypervisor UID too. gunyah_wdt still checks for the
> watchdog: where the hypervisor reports this UID without it, the probe
> returns -ENODEV.
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: scm: Detect Gunyah by Qualcomm's hypervisor UID too
      commit: 13d0dc9cd5f7836e7a3c4f9a34fcf3e03c5823c3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
