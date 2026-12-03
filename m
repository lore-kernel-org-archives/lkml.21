Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287625;
	b=MJSgXTD0Lggq+eE/coCVQpcrwTLRcRIA1Nqn9OdV+bHZ/F2iVveJyjNpU8GboCJ7CRRZ
	 u2on3BEB0jyOqJSyBhhyFVypqCOoza8MNnZLMU7R6LGKXNoR24uPvceD4dKsstaboQC0Z
	 feID5tuqjVuw2F6qR/uXbCuLTD+R4sx9HQiUNGbCQ3g5jijwMAgc0ioZjTVtV408qd5XP
	 LBTSU48AYIgl4OMOcvwYBwWQF7JTFgD2Xfdpsu3qH8vfuTQzjeXLPGqiegUzM7RNgZ/eq
	 cRU+k45Bjv8TCuRFZJHtqWDjf9PszIqT9vYBU+3Otoriw9Hg6zaLQzQPu/IPYXmmqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287625;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=5OUJQkjw0Z6rO0LLQno6GDCYdIzu/6c3zr36U2t9VVE=;
	b=132PHr69YVbtq6i7NssLSL9SUngdP+iSKK5AVTxBU4Q9HQlO/wx4vVMEdpUwVJwKfaT3
	 Yqc8TUVGmWsne97yeqMSbxR4STyzVuWUSND7fe7je8lp6ec9y+8SaaLLliHHk3wpo3CCo
	 CKfugYIpoIzEmePM+cj4p8tcC0Jq1LCZswbfmn0OSTy1IE6UdpnsW7ysurs1XS551Faf3
	 Mi8GE1nzx3ePRYoEN9fJM+/1mrZ7ocTphdW357ZHMAEIa3h2Cqc9Fle7h/PIntPkNoyw6
	 j8XgseGQ+LtkzrJ1eJcqEfMOA8iADqrdGPU6wgCxzg2NBexMIYT0H2Ulih3OP6nAODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b="P+2xz/ig";
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491BA606A32C;
	Thu,  3 Dec 2026 08:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=P+2xz/ig
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=5OUJQkjw0Z6rO0LLQno6GDCYdIzu/6c3zr36U2t9VVE=; b=P+2xz/ig/z1qnRw75ScOMiVw9s
	qNucmkovsu3uW504HL5i4h9mIXAT2CKx4cDpxGgx22H0P8zzxLgQTBayiPPoT0lJnNJ0ZG4mi0ZwG
	y56VBwFy563ca2UfbeG16KXNOZQcTe/8lqvr3UEdCeaeYG+hhF0y/TRzk2VmZUY7FTwNUENjxU7Il
	xxo0+maLQYqVE0W8kea4h1ZoWhEA49nkhv6fKJ8h9CZJYPkDdhpjLJkHf15TR/22BCM/c/iFTQNct
	yh715s8uJpssAwCqKPg5rG6Jh7y09+j6xKUU2aPhzh9vFdvlcXnL0GXNM0oUbj0Ib63Wu4kRecenW
	fcVpwTXA==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ2Sz-000Bp1-2x;
	Thu, 03 Dec 2026 09:47:01 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ2Sz-000KnP-1b;
	Thu, 03 Dec 2026 09:47:01 +0100
From: Martin <martin@rfdeck.de>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-kernel@vger.kernel.org,
	Martin <martin@rfdeck.de>
Subject: [PATCH rtw-next v2] wifi: rtw88: restore channel when leaving idle in monitor mode
Date: Thu,  3 Dec 2026 09:46:44 +0100
Message-ID: <20261203084644.39269-1-martin@rfdeck.de>
X-Mailer: git-send-email 2.43.0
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28200/Thu Dec  3 07:26:44 2026)

After a monitor interface is set up a second time on the same channel
(down, monitor, up, same frequency), the chip no longer works on that
channel. On 5 GHz the RTL8814AU neither receives nor transmits, and
the RTL8812AU does not transmit. Setting up the interface on a
different channel works.

Tested with RTL8814AU and RTL8812AU (USB).

Closes: https://lore.kernel.org/linux-wireless/20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de/
Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Martin <martin@rfdeck.de>
---
v2:
- Shorten the commit message and name the tested adapters (Ping-Ke)
- Drop the code comment (Ping-Ke)

v1: https://lore.kernel.org/linux-wireless/20261203080413.37311-1-martin@rfdeck.de/

Same check as in rtw89 commit e07c9af7bbc8 ("wifi: rtw89: restore
channel when leaving idle on non-chanctx devices").

AI tool use (Documentation/process/generated-content.rst): the
analysis, the patch and the changelog were written with help from
Claude Code, from the register dumps and mac80211 traces of my tests
and the discussion on the list. I reviewed and tested the change.

 drivers/net/wireless/realtek/rtw88/mac80211.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index b14d7fffb98..0e4970d6595 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -86,6 +86,12 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 
 	rtw_leave_lps_deep(rtwdev);
 
+	if (changed & IEEE80211_CONF_CHANGE_IDLE &&
+	    changed & IEEE80211_CONF_CHANGE_MONITOR &&
+	    !(hw->conf.flags & IEEE80211_CONF_IDLE) &&
+	    hw->conf.flags & IEEE80211_CONF_MONITOR)
+		changed |= IEEE80211_CONF_CHANGE_CHANNEL;
+
 	if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
 	    !(hw->conf.flags & IEEE80211_CONF_IDLE)) {
 		ret = rtw_leave_ips(rtwdev);
-- 
2.43.0

