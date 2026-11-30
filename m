Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046130;
	b=zWRMy3WP8ODF9Hu/pSlohj7ft0JWAJUBG+rCaewQ9W8HjKijT59/rJndVnI1jr5qVTXD
	 nF4ZvYtnfiCVKTtO7WGE3OMZilwu6zeMWo5cVROpk8bVOEmn9CZNRolqLNjJNRf585r3A
	 kF9FNYdoZl83lK867BRHw/mceOP5izc7yi48hK9N+x1UCKZ0D/Na61RJkf7Q/N0Pc4mbp
	 RmPtkktoy4yOA37AvrDmQSvAHOb25gsc5et9bi60OfrliZhwIvXnIOIokbUbnJhEBcEx7
	 lGp8uaRnCdN2p/iqpYcUqOB9z8lS6ylvTuHuyrjFR4pcwxSmbCzXHpYR7Erg8q/9Qtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Q3nPXNx5VrHTQ2A7Rl0xdSFJIK/LVj4fWcS6dP8qFhE=;
	b=u6yYP25uEAUo7ZHxfSYkwhfyWW5HrnTaf7EEGJToAPKp6WajNrwnR8w5YwGYh7yHMgtg
	 cw8ezGRunDEgX8axiNXTpSHreJo8tPHbgTrP4zLBQkd5M5evd/3xvi0Ggsb+riRxbzCvL
	 pGkHU8kt6g90YBTdYSmHgNayefrgFihDJmcC+ewLnmroYi0rEXMOkDsbbhOzCoYBGzm9j
	 YwZju9+rHC+ka2wkewFDLQ7A2WxeK4AJ1Q9rCnmQI/bq5sOQoyECxCAfX1O1+dRpEWb/+
	 Rw8pOVxnTJVIpplyAKQv0+xDLvII77UQ/61xyH5oy7PMBxdFbQ7ZiLL73bp9q1Vf4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKnoJX7z;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F86606A31C;
	Mon, 30 Nov 2026 13:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F86606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKnoJX7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Q3
	nPXNx5VrHTQ2A7Rl0xdSFJIK/LVj4fWcS6dP8qFhE=; b=mKnoJX7zb4QbDfxsGb
	gRSw473R136ahPUHFQXGkZXoIi37zw5e6/MheeVV/PrCUxt2MFXwDp1T1JuA+p1m
	kY7fou0xzRwcckpzRUf+7XNpx7cNWHDCeyq9BfFrprnfvGXgFNwsu3e0GalnyHih
	XSJ+AY7TGRgV1GxOBeiKyjLPE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339n9fA1ry_r0MA--.14829S2;
	Mon, 30 Nov 2026 21:41:18 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Petr Machata <petrm@nvidia.com>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
Date: Mon, 30 Nov 2026 21:41:16 +0800
Message-ID: <20261130134116.1411912-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87fqwiva1n.fsf@pmachata.org>
References: <87fqwiva1n.fsf@pmachata.org>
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
X-CM-TRANSID:_____wD339n9fA1ry_r0MA--.14829S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUa0eHUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h58zGsNfP676gAA31

On Mon, Nov 30, 2026 at 12:22 +0100, Petr Machata wrote:
> Thanks for the patch! The issue is no regression though. The commit this
> is patching (itself a fix of a previously-erroneous behavior) introduced
> no regression. Previously, not even the forward loop was done, much less
> the rollback. Therefore please resend for net-next.
>
> Reviewed-by: Petr Machata <petrm@nvidia.com>

Thanks for the review and explanation, Petr! I will drop the Fixes tag,
add your Reviewed-by, and resend the patch targeting net-next after the
24-hour cooldown.

Best regards,
Ziheng

