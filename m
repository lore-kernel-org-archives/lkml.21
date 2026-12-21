Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843602;
	b=JISDNAU5KjAyi1RgDgYzBOdAdpWVZjT8aOO/ivgyb6u3eHidTsbFNvo2x5+oqE2hB8IX
	 tzTlM/y2peSxjqDncpdvN6yYXRESmqb6ADrINeeSClG78csrqe5UEP1Z5/dJ5bfoR83J8
	 XXJwyvzMXgOjghPXBkOulwkpn0vmqZGqYS1SPKuS9pDYHBdr/O4gxlTtKJG+yXp0dKSfy
	 j5r+7hjvJ805RyYzgvyxyhcA/KRZuhDa1e0T/20FiL2mDB8PipMwzyM41l6ZWBiaiVo8J
	 K/sxZQCgVMtDMFU7Dlz32OWwrcBWYViEFnjRhzWVTjiQvh92BR5DMEI0WhBMbNrr2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843602;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=timUt2vUFHGfmkQm3Oi8Z35/RZN2rWPDw0mVs0ArgqM=;
	b=NC7hVL2f1Tm8bNg8NENOuWMLDK1CJxFw69g1b27ptzJNnn/aY0Rl5c2fLgxn4MlS1qdq
	 FHmafTqpkbGyR5PH016RzOFocOBo4Or9M2FNr2Yy3uZAaFJNKzeL/TicKc9pcSALxffrR
	 udkoJn3Eo2iegFpQraGqeSEhqMk+GtWpC3AG1e0lPHFUtGf7/c2kFo7h5pyMs8zwEGr3t
	 48bQ61cKddAoaAk6CHgUbpuDhooUmh9or6iaNM9B5owcZ3xXjCRTb0FqOzM7GKc3HDkJy
	 BgAf5GB+syFf6FEWc/8DOVCVBNvqbb0xZC54BifAO4NfyVFDImf4J2kkPKSL7N9m9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kttU2hi2;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DFB606A33E;
	Mon, 21 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DFB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kttU2hi2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843599; bh=timUt2vUFHGfmkQm3Oi8Z35/RZN2rWPDw0mVs0ArgqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kttU2hi2g7T/sIzRfAq+wgk/2iTiAM8gczTCOEcRpHF1PE6/9QkwVbxvQ4WIe+2nv
	 4E4OQcM7jOeStavL6a/cdMvmuGF1cFchfj2a/B0rGq+dti2kkSNxxCDOw677/jjcPI
	 nxH9DreufOffk1sGgLxLIefuzfD7Sk0C48KG0+Ms=
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EF706E7D; Mon, 21 Dec 2026 16:59:55 +0800
X-QQ-mid: xmsmtpt1797843595t240s1wij
Message-ID: <tencent_089F1270F01F1BCDD8E5384038C905523409@qq.com>
X-QQ-XMAILINFO: ND7qRx54ek/pqa7rU05PssPm4uJjLAVnwyuN3AZbWqZu2NZdooIJGd1oCx144T
	 o5KQrGrt4yettNvMblUYAT/jj1i1Gp9EvQfdXUXo3tXv45pByO6zHR54CymmJh49aoY38UyNFIAd
	 UlakcvKT2AVmkRZvM9kx2m90W5nchowsqLOvkCBRjEAIPU/BNrD5f9WCa0fV2cc6D0hsUg0kHCi4
	 TtsxZ6766B11gncIgODRCbmKMZsjBc10tDVOk5nAPgxtoxdS0HCu+Ne9Tfnt95pjrzio4fW0Xz0N
	 DWPImanuzpWqINySvC45ItcUH9gWMp0Qjobdi7t+EES1AOa6DQkdo4FskOXw5gDjcL9O38fwmJFO
	 aFQgZLeGBEXkYGEm1TzBkhLm+dn4oj20ynRLusz9nG4Ix2ouiFfGbLFtm2IVzdfCFhbJT6/yXxOj
	 JTgxu7VqDscDrnjfauqJ6t8nmYamH7oF6izph2hmeKkCAg3AfBWgjrIFXXLblFVdrGz4YbnGz9i8
	 JbcX1BZBlTqjsBL0mUaczV0+284h9Eb5skoWJtc6BXtgasF6C9daKhy/gwNQ12yQqPMuptLQrlCL
	 WsvCvDKLlx+6Vm5RDgXBlSI7KYPFr//JmP3U/WU1F+N8l86+79Df/NJWvAIYa0hq454ifo6Ix6xC
	 F1uFV6kGm5Hdh0SgDLA/OHk3jGtPCLCsgQt4JIqlt7JdZqQI/EDpBe9D/stydG/XQxqe9RePx22H
	 nzLcsHKInN4UY8slgKgVO91iLfoL/Qb8dQmtrxf15Fob62YODpA41QrJJ6e6OG4QS/xfxwKg4Db/
	 hXrtxBLqF+mQI+jShCwCCfIQHCRiSfZM6sfNCkZRVJv0ES9YYuMhHdclTd69WVOxyf08GZc0QBbT
	 3KAk8iL4IhRv+EnR5yYiBgQrD+u+i5C/GHv1wcxVkH50iAy8yGboEVI0z0y0GIEXseTN1XvpGLWC
	 0Lj92G9uE8n9TXZ8X5EuLQmsw9N5kRnbZWd9UqCMSZxFA4zhiUUiXz/wfif+/rvEPIBFLqR50lou
	 jpiznsY+MuXUgv/1qw5aUgUrbsICaM70/uTFzgSc6xOmSn35nGrkI4MXFVhxFK4OH8vanMUNius1
	 49IAmIhQM9EbtUdVsK71d6IFVvg3maaxmKSo2R
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 3/3] seg6: enforce seg6_require_hmac in NEXT-C-SID End/End.X
Date: Mon, 21 Dec 2026 16:59:51 +0800
X-OQ-MSGID: <20261221085952.808-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
References: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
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

The NEXT-C-SID flavor is handled by end_next_csid_core() and
end_x_next_csid_core() before end_flv8986_core() is reached. When the
SID argument is non-zero, these functions advance the compressed SID
list and forward the packet without calling seg6_get_srh(),
get_and_validate_srh() or seg6_hmac_validate_skb(), and without reading
seg6_require_hmac. A packet sent to a NEXT-C-SID End or End.X SID with a
non-zero argument and either no SRH or an SRH without an HMAC TLV was
therefore forwarded even when seg6_require_hmac=1.

Run the HMAC check in both functions after the argument-zero shortcut
and before advancing the SID argument. A small helper,
seg6_next_csid_hmac_check(), is shared by the two call sites and is
compiled only with CONFIG_IPV6_SEG6_HMAC. With the default
seg6_require_hmac=0 the behaviour is unchanged, so reduced encapsulation
and SRH-less NEXT-C-SID packets keep working; with seg6_require_hmac=1
they are rejected like on the decapsulation path.

This fix was developed with AI assistance (DeepSeek
deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
reproducer and the initial patch, and the human submitter reviewed,
built it and ran the A/B/C/D/E/F reproducer plus the SRv6 selftests on
v7.4-rc7.  Reproducing the issue does not require any kernel modification.

Fixes: 848f3c0d4769 ("seg6: add NEXT-C-SID support for SRv6 End behavior")
Fixes: 7458575a07f1 ("seg6: add NEXT-C-SID support for SRv6 End.X behavior")
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/ipv6/seg6_local.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 1124d34a9..ee9e4cb0e 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -498,15 +498,41 @@ static int input_action_end_core(struct sk_buff *skb,
 	return err;
 }
 
+#ifdef CONFIG_IPV6_SEG6_HMAC
+static int seg6_next_csid_hmac_check(struct sk_buff *skb)
+{
+	struct ipv6_sr_hdr *srh;
+
+	srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh)) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
+		return PTR_ERR(srh);
+	}
+	if (!seg6_hmac_validate_skb(skb, srh)) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
+		return -EINVAL;
+	}
+	return 0;
+}
+#endif
+
 static int end_next_csid_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 {
 	const struct seg6_flavors_info *finfo = &slwt->flv_info;
 	struct in6_addr *daddr = &ipv6_hdr(skb)->daddr;
 	enum skb_drop_reason reason;
+#ifdef CONFIG_IPV6_SEG6_HMAC
+	int err;
+#endif
 
 	if (seg6_next_csid_is_arg_zero(daddr, finfo))
 		return input_action_end_core(skb, slwt);
 
+#ifdef CONFIG_IPV6_SEG6_HMAC
+	err = seg6_next_csid_hmac_check(skb);
+	if (err)
+		return err;
+#endif
 	/* update DA */
 	reason = seg6_next_csid_advance_arg(skb, finfo);
 	if (reason) {
@@ -555,10 +581,18 @@ static int end_x_next_csid_core(struct sk_buff *skb,
 	const struct seg6_flavors_info *finfo = &slwt->flv_info;
 	struct in6_addr *daddr = &ipv6_hdr(skb)->daddr;
 	enum skb_drop_reason reason;
+#ifdef CONFIG_IPV6_SEG6_HMAC
+	int err;
+#endif
 
 	if (seg6_next_csid_is_arg_zero(daddr, finfo))
 		return input_action_end_x_core(skb, slwt);
 
+#ifdef CONFIG_IPV6_SEG6_HMAC
+	err = seg6_next_csid_hmac_check(skb);
+	if (err)
+		return err;
+#endif
 	/* update DA */
 	reason = seg6_next_csid_advance_arg(skb, finfo);
 	if (reason) {

