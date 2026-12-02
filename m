Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188558;
	b=InhI7KKckRs9UUCsDy6Yo7hxa4HuNadkeNfUrrlU8BTi0swMQqFMdP0C2cBM/5IErzFr
	 UykCAB8xcLymdDrQyGL5/XlCO6SodH2WfHElcX4aHSrq3y8bEmcAcpgrK4xIsf1CfvAnu
	 7yd+yzFG5reM/iK1CMcrDDGsMa8BJYSnFD6E+Zt0p7kEiBCAiludRjhmnhi+u4z8SOwSj
	 xtgjNZpJpiI3KVH3muJ10popBubuZb9FOpoQqAEYxc8XdInat93YmU+eEKZFDr+c5LzmB
	 e/cHSb2Gfyp2jZA3/dMMmS3uW7B/nhNhvc+SAcwVdmMZnSrK7GpkaRbhbqautARUmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188558;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TL55QZhKDz53ofmE5cDYzXXG2gefOT5YO0VUbeQgV8c=;
	b=U6Osyd8/BO2IGSFFSZemCl0eDQxRA4zbYKErw9RpJqfr/ThwdBlmDiV7E0WZRGQiXuX3
	 RNGpWZQDjAN0AJ11uvk+I/DBBW5v/F9b9fTtLtcVCbkfmG8wBvFpaE+Ciifz0swbFKWyG
	 m/YDvZaYW8xnNHuWcMudGucRMlNUezLVDUDC62z75GtK6cHH9vkG8nr4+XW1ijWSTwc+c
	 o2becruQmOwxW3xHvKgVupJNtxzE3WSPV1+JBPorrFcrdzaCPXikx39FZta/eLppuYT52
	 zQOseMbcb6yhwy568ZPCy55KZBci+4hNwglVjk9cADBbZovNQrJuQEmXIr3swA0STgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iNbi5u9X;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E510606A31A;
	Wed,  2 Dec 2026 05:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E510606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iNbi5u9X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=iNbi5u9XZCUYslYJfkFRm2C7cPPZ6x1TOXsOuoIfYT5GWUgfq3awCFNXIxD4RohI5CRGQG9lmAOts
	 6nDqc94zzI6RcSv66n0vCD9gYLhqBVN/Lr5lJx7SC6oeYOOfqxV3qYAfPwVT6RbCX67VmpC/Xm1Drn
	 VfbOVj5lGB8hG20I=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b0fa983768-68a21;
	Wed, 02 Dec 2026 13:15:52 +0800 (CST)
X-RM-TRANSID:2ee16b0fa983768-68a21
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b0fa9868e3-384ce;
	Wed, 02 Dec 2026 13:15:52 +0800 (CST)
X-RM-TRANSID:2ee16b0fa9868e3-384ce
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Elad Nachman <enachman@marvell.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] net: prestera: size the firmware version buffer
Date: Wed,  2 Dec 2026 13:15:49 +0800
Message-ID: <20261202051549.927-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

prestera_dl_info_get() formats the firmware revision with

	snprintf(buf, sizeof(buf), "%d.%d.%d",
		 sw->dev->fw_rev.maj, sw->dev->fw_rev.min,
		 sw->dev->fw_rev.sub);

into a 16 byte buffer.  The three fields are u16, so each can print up to
five digits and the format can produce 18 bytes including the
terminator.  gcc reports this in a W=1 build, and CONFIG_WERROR turns the
warning into a build failure:

  drivers/net/ethernet/marvell/prestera/prestera_devlink.c:359:43: error:
    '%d' directive output may be truncated writing between 1 and 5 bytes
    into a region of size between 4 and 12 [-Werror=format-truncation=]

The values come from the device firmware and are small in practice, but
gcc analyses the full u16 range.  Size the buffer for the widest string
the format allows, "65535.65535.65535", so that the reported version can
never be cut.

No functional change for the versions seen in practice.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/202501110646.aGxZ97Ug-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/ethernet/marvell/prestera/prestera_devlink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_devlink.c b/drivers/net/ethernet/marvell/prestera/prestera_devlink.c
index 33dea101b..d5a04a4bb 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_devlink.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_devlink.c
@@ -354,7 +354,7 @@ static int prestera_dl_info_get(struct devlink *dl,
 				struct netlink_ext_ack *extack)
 {
 	struct prestera_switch *sw = devlink_priv(dl);
-	char buf[16];
+	char buf[sizeof("65535.65535.65535")];
 
 	snprintf(buf, sizeof(buf), "%d.%d.%d",
 		 sw->dev->fw_rev.maj,


