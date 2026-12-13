Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206507;
	b=uLUian7sdQko+4hBR9o98rEXHHSWojkRtPYQzZg/3DWLG4C+F8Oz0Lt9/A81ZJCmPB3a
	 wl4L2MB83iBLjN6jP6YOw63B9vNIGjEhC4+QdkVcbRG9k/CZFZrpzi6E7U/lhnN+2uZ+t
	 cLLwYCWq7/RVMIiwmETlJDTbNyv6y7S4Td0/hrMF/9CNZcQE1CSTqI1pE7+BTLudlxbKd
	 ZRb5yS/DyM+I2+3exdZKTAJ3iBT7UqS1A3FaiYmEIsY6dE2h35yXbngo7ozPgLAyEykr5
	 mrYLsiJYZEFCsOZD5XdgpUyrML4Gyarrb94NVBhhAbRwFAgHhxeoH7Rezr+JXmVx/Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206507;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=b20i4TBTMeHAx8p06wh69L6pjzROCnY3ygNG6JbagMM=;
	b=v0qxQP2nqohXGXY1KWrkiQ8vypdjMkvnI0IfDK7OtFCPMYBlIhGkwqFkRTXfjW8Ynxn/
	 J27zlpls1Jv+ecRvuGPqabD/iBpQzOBwvGYLcmTqSyUPQ8Zc+W5L1bALaFr4MC6XnqZWQ
	 xIHAC/E18tnpLH1Qp/uzlQlhXHTZH7/p8yxOqSZwVVWIH/ViYj+R9Ie0xhL2xNkKFI/Pi
	 LVckSDYDMmKOaRv18k5IaWh88R55ZOkypKYyXOCuhjCkLXqmE0exTDvEjBePXyhuHo7gI
	 UGNUpPWaRfwMNrk7pnG+rbPsztMs4UJQmRNDUqdAzVIdNsPRmZloG30VZs8YoHQ9MUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeSIkxsb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E28606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeSIkxsb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797206507;
	b=bD+VlWsLY0g1OywswgxApPmNUAFPkbc62OkpJZPeNouY+dK2gRZxdB9O6tjFRzVYHBtL
	 qt/KDLR4UfMp4Yi0jTr4H3E0fDYpOVrY0HFDJ4hQdnz8J26fOhEscmB4CWhTGXpm8Mcg+
	 8Ho3Qcd+Mz9IHzCR3EcVWPS/cf+XPbU6fOQuYnJ1fTtuL9+3SRUfKWCx/cQ/otOC67UTM
	 cBHJ4d/MlZboVSP0L/LwatsqEpgXR0UAJMqGCJ8zxk/cFSZ92kUNgxRT0zGsWzTSJ4wFo
	 oOZ4bIhNZZs2eTWT3hUg6k17QiO3ziWncmRbEq4LS9wXmBDdZqPW00wzsg9WHkeWGjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797206507;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=b20i4TBTMeHAx8p06wh69L6pjzROCnY3ygNG6JbagMM=;
	b=E7wsPFjUclVqL9stlenJGQXzbIzczaEFNWb95QM316RHgNaAq0lfAW5ik8EECUJZQrbr
	 IrkEqeNdILglXAXhfUD67ZVStLb0JJV84dHkT9bt/OS6jb1ZBJWrUx2iLS43x9lUx8uKW
	 BE2PRQMKFDy7ppnE+JnX2vseb9yb/7yvGtbUmMOqYIu6u9vCRtp8g2c3IltNSWg4O0IiH
	 v2qM5k228KcYRJYenH23jSLjHLvMS3bQXxj4/fagmZr3KCt4g/c/jyeUpaMpLbeh/O0HB
	 /QUsHHpYENtAdFBziMkt6zoBzCiQkqSIC7+Jb/NHbfIhVf1Ql3ImIdc5R1xUSRU0Pdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4E3E1F00936;
	Mon, 14 Dec 2026 00:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206507;
	bh=b20i4TBTMeHAx8p06wh69L6pjzROCnY3ygNG6JbagMM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TeSIkxsbte+URaSXhlykGehvEmEdAZQWPIowJAil4kQuFcp8jNEkUr+I9gTuVY2Lj
	 eWsNVgNSqvtvr8xqGqThk3qXmj6oKDvQkdjGjim1+ZLLfj1HSe1MIeUnFvKV3BUqLL
	 CWojBE/kqPl2VmQErPpLmyWp/9HU1R9UHnJvQiqASLURcJfIKoMgt+O4gz0N+oJiJg
	 KHsU3EWlzdKwQqgHUx9P8tDMGAE+Ie7YlE1HjcyJY8f4iE0sRLqsJHHUgATcGETKdB
	 FwDPblwRPBj5XUFutHrwAbbR8ikS2KIOHh3IDUVcXtaOXuARI6N/WbWOwwzkS/vOaP
	 g7rHO8sEIwP1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27399537B5;
	Mon, 14 Dec 2026 00:01:46 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v6 0/2] soc: qcom: apr: let drivers install their callback
 when ready
Date: Mon, 14 Dec 2026 07:57:18 +0800
Message-Id: <20261214-apr-v6-v6-0-6c5aa5104206@163.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf62QJkZeJVpYjjWbCoUIpLsHv
 QO8hspFuCJQQ+FbqpwHAnlFWPd4bKwlIRBsZ72xxul4FX17bf0y5mVIrusHKMJVOMvzR9P8vh/
 fiukwWAAAAA==
X-Change-ID: 20261214-apr-v6-26b9fb7d4037
To: broonie@kernel.org, srini@kernel.org, andersson@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797206504; l=1538;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=BHtoWBta0KFWcfnKM7CPUmXEG96GhhqPONpG2l02oCM=;
 b=zjI3mVigpIkW+gdcEQ6WF1YsBB/zb06yBBRF46dpdnYorshD1macW1GBp5kK+w32v4KCLDN4K
 aWitqd+H91zDFSe2CrdacE5eWaoX0oeyp+akxI4LVnGZdwi251yDZFL
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

The APR bus installs a driver's service callback only after its probe
returns, so a reply to a command sent from probe is dropped.  q6apm sends
APM_CMD_GET_SPF_STATE from apm_probe() and waits five seconds for the
reply on every boot.

Patch 1 adds gpr_set_callback(), which publishes the callback with release
semantics and drains the receive workqueue only when an installed callback
is removed.  The core uses it for the probe failure, remove and fallback
paths.  Patch 2 makes q6apm install its callback once its driver data is in
place, before sending the query, and publish the q6apm pointer to
q6apm_is_adsp_ready() only afterwards.

Tested on the Xiaomi Pad 6S Pro (sm8550): the query is answered while the
driver is probing and the boot no longer waits for the timeout.

Changes in v6:
  - Clear the callback with xchg_release() and drain the receive
    workqueue only when an installed callback is removed.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Yong Zhang (2):
      soc: qcom: apr: add a helper to publish the service callback
      ASoC: qcom: q6apm: install the callback once the driver data is ready

 drivers/soc/qcom/apr.c       | 48 ++++++++++++++++++++++++++++++++++++++++----
 include/linux/soc/qcom/apr.h |  2 ++
 sound/soc/qcom/qdsp6/q6apm.c | 24 ++++++++++++++++++----
 3 files changed, 66 insertions(+), 8 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-apr-v6-26b9fb7d4037

Best regards,
-- 
Yong Zhang <zy349931@163.com>


