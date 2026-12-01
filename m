Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109099;
	b=GrmX5uJAxXgS3L19XKXyv1xT+TcBMv2R8ptt4z2qODwIq/Dec6XRnm2qRrKi8xGOSMxV
	 NbOezZE/ZG9J0f5x2AlrmZwYjvgVm6wtb3tTOLKYo1cWXDrPozRiaGcw613j31GVKr7OD
	 aVD0FhAGhM3V3y2yS68TYDeGHVDNqBZWirnpZUC0y9CB1w2cLI6JmjZHt/RXPY7M/7wsY
	 Qe1vIlJWc6fWzytlPbImHaCRXdL9V2o6WlBSEA4kRfLtMO0mYMBzYIaE2z2PxiSHET9q0
	 HOLZfPspbJ9JgfOYS8URY2pRpsPJaw22T6LXHOWfdgSIJn7euWSqDIY43Q5WroJLRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109099;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tQjRaINE6zZTk1raLRAdMeC70skKwZO0SkqtqJF9318=;
	b=tR7JBkKT7o5Nk8BJ9XwJYxQcBHjleVXo8kzzpbYXQCKuKNYdtG74dpC/sjcGPIUcpKz7
	 VmNhben7FHwtFcW/kLAav+4MHGB9e9yIgxWKjGZL5oA/pcS74+viVbPrSc4jfwkiL6GJQ
	 xcoQQ7Olwzr54Oan+7xbYjC/rC1AA2UxI6yXyndDXpUDTLMX+j61sDb6Il6zTCytMjPaH
	 VaHAu1ZoFnLAPymLZHdl8W8bjieLuYOpmwoIVBquhlaIrTIBmzU2z4NXTIiT4XeICguvg
	 pd3mT22+2chPPjw/o9l/6PoHTnaRzxjqHCbZdK6s/yoPyVXHyN7nUr1c0lP9S/q39vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iENYmqQ5;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAB73606A33C;
	Tue,  1 Dec 2026 07:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB73606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iENYmqQ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=iENYmqQ5R4d1fjtt1NMgNWZ6HcLFRqN9pmXVG/cP9JbplpE+uy9ChTFLeUenKd5LdVktoODyZXZoj
	 7qeyytLzLZKDtXYk4TDyXIDakLzARbbNBY7zKiMnxOdGUUhHbEqnvkvzYMTvIJhvJubrSGyHd6DA6E
	 uTSmQ2DfPlbcuw+Y=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b0e731bebc-88ef2;
	Tue, 01 Dec 2026 15:11:23 +0800 (CST)
X-RM-TRANSID:2ee96b0e731bebc-88ef2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0e73190aa-149af;
	Tue, 01 Dec 2026 15:11:23 +0800 (CST)
X-RM-TRANSID:2ee46b0e73190aa-149af
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Wells Lu <wells.lu@sunplus.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
Date: Tue,  1 Dec 2026 15:11:20 +0800
Message-ID: <20261201071121.258-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179610001649.3146.6303117369174207988@kernel.org>
References: <179610001649.3146.6303117369174207988@kernel.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Hi,

Thanks for the second look.  Both in-scope High issues were already
addressed by a follow-up patch sent later the same day:

  "net: ethernet: sunplus: spl2sw: fix further OF node leaks in
   probe and remove"
  Message-ID: <20261130071505.1232-1-zhaofeng2@cmss.chinamobile.com>

It drops port_np on every exit from the loop body (the two continue
paths, the three goto out_unregister_dev paths, and after each
successful iteration), drops phy_np on the -EPROBE_DEFER and
init_netdev error exits, and drops mac->phy_node both in the
out_unregister_dev unwind and in spl2sw_remove().  It applies on top
of this v2.

You are also right that the v2 commit message line about the
post-loop error paths being "covered" only referred to the
eth_ports_np reference; the follow-up patch covers the phy-handle
references on those paths as described above.

The remaining pre-existing issue (net_device registered before the
driver-private fields, phydev and NAPI instances are set up) is a
probe-ordering problem unrelated to the OF leaks; fixing it means
deferring register_netdev() until after the NAPI/phy setup, which is
beyond this series.  I can look into it separately if the maintainers
want it addressed.

Thanks,
Zhao Feng


