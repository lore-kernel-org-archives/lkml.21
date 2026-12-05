Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796429146;
	b=lkgg+kyONoNjk1WiOZxQweoiGjLIa2yJMaXfBJgKjk3yCaieiEiKcC2Qw/Ehjz5DvPAV
	 vTz+pUNb3RoZHLpqQNWmTibEdNojCl7AStkoiWu/ot66L5fupTJUXqzpr0lvxn7bpMgSr
	 WZghC+PnWfPfkjdsy8mp9kiZLJ910XUBgW5B79lS1aUkGiLEKni8GNKglujjDLf94yB1I
	 w+mNrxJNOzIIrcWZChpEmF6zJj351J2v3b5AG6iqFMdz37JOcoyC1oMcFTNBAs685lj72
	 yXRO3HWWUBr77rZodwJIIFHfTexgC0LJ/69lVKFydNZPpMQqH18scE79wuGN7K8vjkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429146;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=;
	b=YD75sbZOCER5HsuHAIIS5RTUYF9tR82JbgTiOl/AanvhcdrOykSoEQsmQIrsOxc3nVQG
	 c1C0M1SEkNKNgtH57v7g+AsP96BfwMgx6BLhxnoAMwL2kZMZfdK9Kuu/UTDLMDzNZ8rql
	 jSE84+d8i/5DNqDi9QnuKJ2Fi1YytoAuYQhcLNNr0MDGvwrqrA9bySTBfciPLpOs5skiZ
	 xi9VUpE/JGYtO2+mdY88Khmbq+aEfWgAtvyUterf5Rni8CivXo+8PkT48xSvb39mdwlcI
	 +CJ8FZivqOyVyjqt6iRkz/H7Hs+bnjKX/nGa45F4y/6ZRlxLGdRPKm5FT7des0/3BIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhVAIxAU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD4C606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhVAIxAU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796429146;
	b=ciOoRcRaClzzyYbGz2x2PrYgs4mis10K6PsqLA0OlWty/S0/ihovRsoSzwL1ESwnxKZ/
	 /yRwIz8bEebZGrEjLqH6xVEBdSlmnw1vJwS/wyjOKQ6YJ8YfKEZil3L3K0rVbZWDHKmU1
	 +KQWhwmKLexLHvwvSXNpVK2K+uznHlk9IkB7+ZHrFMSg21nXI67muWuj0Sqkoi5CIMk30
	 qPVQnNW7Omv03SXJfrgVKQM5TQRPzdlmSJJVMkQ4lrfqb4N4UHgLGwL/mes2ku/j/IkRm
	 rHnidDdS3kxt7ndo0R5rguB+CivrnU8/Wf7FoCnpf3+/0xsu3IAiZdBI/4w8EsvnYjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796429146;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=;
	b=CCzeXI2L6L1JBXXoyvPuiII+qsqjgBizNkEgn9ZNO+YPGc7Ai1NgotylMcuju2JKJk/g
	 kD7eGKMREb/ZPgO3tyLsq2QzxXEAtKwA9aaEPVC1Q2HL4EMc+VuxL4CW2b/LUIPnyJoRf
	 r8FhnwF7Pw8Ev3hPA8/C54HrBgESfR4mdJNyBMmIfflat1wm9fbBF81apn4gSM0fYcvTh
	 q4P2o9HBZMdBRtXd5qqyZKfCl9CcaZpC21uCLSuqpELEZGYqsoZN4c/TT7cUmhDAEiGfm
	 4f//cKmEtkSm4tm4odmkwH9uIqSzVctNa/pw6lCwcLLuMbOLzBqVa3ALrCTZrp8jbXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C8A81F0092B;
	Sat,  5 Dec 2026 00:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429146;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XhVAIxAUcgnD5x30GvLmh1Fz8oOMKXzZj2hfBoQuKFqp4kh3WNW4sQJcmadiNDziT
	 TtIllsLQGA4A9wYMZ9K17re/1MwJUolVhycTuouSSlLHy3BCEyGtFUOmKlsKn+veLr
	 buYp8Kqh8ldB+1iL76/y/5oZyRaO64dxR/4ZK3/6NZO0cNy74vggBmGW+9/37Ksd/8
	 V9kSUq1r1oWTbxxqSklRQs2So7fVN/o4TWokVERuyXWruPSOtOp9wERuHwIhkPhbON
	 7JsdcqmkrGQTgbUQmETn9TvZ3uycYN1mN80lqRJlXcJjji3m9uvdricHpi1pQmR3QR
	 3IQysFalJcdEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E1CA500C9;
	Sat,  5 Dec 2026 00:05:45 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 19:07:22 -0500
Subject: [PATCH] platform/raspberrypi: Pass NULL as the unused vc-sm-cma
 result pointer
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
Message-Id: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAA0KuQWTsJbaB+rmJcQBl0TK3NDCUaw
 t0tuHybt4CSMClcqgWEZlZ+xwJzqMA/ungn5KEYbG2dsXWD0mnqSeSbGGeP+sKYQ0AhzWHCtm1
 ObjieR+M8lCMJjfzZ/+vtb839k/y0pbCuP+RgveWBAAAA
X-Change-ID: 20261204-raspberrypi-vc-sm-null-result-55486d79f16c
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796429242; l=1282;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=U05C8R5otJRhioO+sTHmUtF3Q+3PQTR5L4nh85a7zKY=;
 b=Fl1L6kcIuCavPa8nhbBykOa34wM/cwa5CJPLTMze0IHY8R+btSGCF+9x+37x6mZBCfOc8ndJ4
 iTtFMWwoUvMBa9b93Nbco44Bj0kBYqfkrtz5V4qnzH8LMz7h1/Jbwo9
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/20261128 with
 auth_id=1670
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com
Content-Transfer-Encoding: 7bit

From: Felix Huang <akafelixab@gmail.com>

The VC_MEM_REQUEST_REPLY call does not provide a result buffer.
Pass NULL rather than an integer zero for the result pointer to
silence the sparse "Using plain integer as NULL pointer" warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 54d3187355..77a9b81de8 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -508,6 +508,6 @@ int vc_sm_vchi_client_vc_mem_req_reply(struct sm_instance *handle,
 {
 	return vc_sm_cma_vchi_send_msg(handle,
 				       VC_SM_MSG_TYPE_VC_MEM_REQUEST_REPLY,
-				       msg, sizeof(*msg), 0, 0, cur_trans_id,
+				       msg, sizeof(*msg), NULL, 0, cur_trans_id,
 				       0);
 }

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261204-raspberrypi-vc-sm-null-result-55486d79f16c

Best regards,
--  
Felix Huang <akafelixab@gmail.com>


