Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797877532;
	b=WkYKfa27kgr7lZmui921m2P+5pkDToGYDC5Up0lrVQbVWuRRoKtZ5xRLpFHCR5hk+8DN
	 X2Jq8g1xgFXJk31ORQRDXlylJK5x2yqTq/3dzfMf5nWQJWURsBN/asjyAVhzFxKJt/eTi
	 ajwnZtXGJcpdrL0N6qfzUHUCp2X7EKXZjHgedOjq6lCVBagQA9mRW2ReWcQAdSfFfRyn7
	 lvWvAp5KiMcwcxrnOxvrx2NnFCG7I2MOQkyFDBWoQEsqQFmS6rl6Rospr6cTc9gawGRhX
	 apuMWFMGFNKUFYHNsBWXZW30aFM7cB+uN6m5yAUEi+Soy2fXC+TQ7hs9XVJXT2Yjz1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877532;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tEuquvCWaCQX3Qq3HexL6WKYqc21G+NtrnDKFZqpCcc=;
	b=fHSAbKdiVp9BDIWCWIHgnIc3eNSppkk3xmvflAmGshr23d6k/bg7XTT/FrpcJVruLzcn
	 Wx5U26pY6BtbHTZIQF/fhuS2jZiJP3S4GrPGdRnIbKGBwHAfwflxDRetQI3cww3M/4Bdd
	 GLRdCucyAdMEeT87sKg0wKYWIS8uzHWfeJPXvl7B/vA62EKikwIhotpHhq1bIyC2vbrWo
	 cAnZNVsZWIzr74YO8zf0EXv9UPH7jBS6ZqZiD5K1uk3m4Baxf0JaNwAiznfm/hjix0AH2
	 GemVDRGg2PgaiDAvGh1AvrB89zTPBPhIvP9MSGjvg6hbvw3Zjnzo48wTZG8Q5MNSSlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=bumBsSQP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.16
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010016.outbound.protection.outlook.com [52.103.2.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B18606B848
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B18606B848
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=bumBsSQP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FrgpdVGxf1c0rUly1kQPXFJJgJnT8w4nr34lEuB9EPE28m2qa2mB9F7js8nOwJDO6k7N1EH5RzBhvXPHzdUOawdljIhR59QJexTil29yYXO0WCCtGY/0YE+NpJI7UcctygwuUeNLh1sZK6GlqzZkRZ9u0wjwPDvHuV73CGL3j1t/z4jhcjZSWV+ASBWGJFAUIALRzWGcUeosiCsEStLeMxvdfNh1SuWNIOoPOeoIWlU43EouC2lSZsdrTUfJm4eSayQvhH2fagfRTIcWMqh+kcnzlx3ZA6N7ADZO/aTyTVffzTr+12I7ObGWNusFoj0WYyoGCTZMizTKWoulC8etjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tEuquvCWaCQX3Qq3HexL6WKYqc21G+NtrnDKFZqpCcc=;
 b=S1AuldNV456eGCm6ZlFpo3foba+s0leJySrhcXEyXOny9TFWo/fmXvqlhfr8oKJgMRzZcvuBO9hOCsetIGGzQ6Yla/yEN3mg+GoybMbYgjOUCsftc46HzyUF5YBJMhUBGV9EfZuYMwne30qjS7PGGTuS8ojWzM6Cwq+wtKQxFzypaNnIYUOZCjS7tXaIqb3n3HQCjMqBIjt8N/EUExoM5jRXxseviwM9junEwJDUJ8o+oQNayABE/GmtG+Rd4cWQzffazvuw9O/bhzH1ttxIuaOSkINtoqUG8W0webKTKGWplmiQbi/QyzP7U6jnuod0z1gyf92hpknPoVebKDo73Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tEuquvCWaCQX3Qq3HexL6WKYqc21G+NtrnDKFZqpCcc=;
 b=bumBsSQPFXjTr92X18gTSJo7eQq6NdGrpHcq7N7LcoIGz09XpYTPIlbzj0Up8ywwFiY+Xx9k+oqUwMVfSBclCA26+1+6x6pmQKi0/LGsy1kOeLAEyZrXF7VkCSyXwlxQSqnK1ku26gFJykTlAyfZ7ofeHbYIV9x9bMQyas37jue1eF0Ndh5OZC5oxhjVyfOTru1RJgOSROnFsGkwXnTVY7c+A3M1i46NP++RO518t/8GIGnfFqgIcJqMjW/ovsx5acPgWTVX3pYoIsHEFR+UzRjfSg9WFNA37MyJ7+8hLCUXt5ICpbI/HQjtGeYM5WslsAbdiGuml3Nx1ZKzHc8ziQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by BN7PPF9507C739C.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6da) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:25:30 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 18:25:30 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH] locking/mutex: remove unused 'pos' parameter in __mutex_add_waiter
Date: Mon, 21 Dec 2026 12:25:18 -0600
Message-ID:
 <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR11CA0024.namprd11.prod.outlook.com
 (2603:10b6:610:54::34) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261221182519.269458-1-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|BN7PPF9507C739C:EE_
X-MS-Office365-Filtering-Correlation-Id: 604199c0-e6a2-43f3-a01b-08df5f8fca8c
X-MS-Exchange-SLBlob-MailProps:
	9IecXKUgicApcBHgIkF1u3SRiU/lhwt0E90cg5VKeFXBubIOmZFPUr7D6yELFBO7uVfGNp3DCi+fe5zO4hBsUySiOwITXnGltgHJifCxYqD1/pq1R+sgJmBbqjg0+IZEm7kqkGIwtSAr9VsDetmqw0p6OYrdOn9CY6cF93UvV/5uf78j3vgl86o7wqxi/svwieiPZBr/K+5cgeQ7VErl4IblReXXcJ+CvqEWdsen3KYfpbWuOZSJvYvFvvnyCf9uYSyUdiM0aZ0lB/1ntg3j7t+/T8yiFE1pIQIn/WbMavApZoQNoEhIQFRm3PMj+EGcgMrCfoFz91zh1SZYDKUmjNkLZOxE2SZr/2Q9sJMxeDYbHJRKpvqdM71OKDGqUE9gWGH5b+fjA8lI8lcYXGhWs7KS0TSdkDYfnjDLjedWoHK64232YYeRhaYckTtvDwKTJ8pkyAGHIEtHGClaXajgrICBl3maEWqCUyJGOFLEwBP4ZZPrf3wM4oUWnaoyp8lezhzP5OxOXHZQtAwziXUdQzK7T6vea4NjfH38R71B38Q+qQl7stutiGfzYRv5B/uEuyYQL9B2Wiht1ovjkyU30/dT+iupCh7jL6l9ySsbWQR3H23z1/P0tj9CIkknbQ79wxZjXtTETVa0psbVTa4Flf7D4jN/5bkke1e7CU4+CYSDxVgxkZPDi9JKvoYrQ7aKgazMbJJHUIWqOluPLCGExakyWwOJAap1U9aXilh0nCmViYY/Xk/sBw==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5072599009|4140399003|260925184616899003|15080799012|5062599005|22091999003|23021999003|24121999003|24021099003|25010399006|22141099003|39105399006|8060799015|19110799012|26121999007|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?U6Mi4vlIvgZdh4fFF+oSyvHLnRXPOcGaobAZNu85GKE9k746V/z6/MnFERRG?=
 =?us-ascii?Q?sNWZHr5LjDpjNQfvEYf4darxZnOTHmHW5K0aV4qfpNilQOJ4gHBY1bgsI4rt?=
 =?us-ascii?Q?K/H4BkmT1X1hIAgmnfwJ/AANA/hoa9hwGsQ6adCEkb6Zj2RYZFp0ck4xldAC?=
 =?us-ascii?Q?R/m1Uwxfk5vn2HB/SFRen7anUi6U50rjc05FPiGbYVYgoLN7jdZO2SnXWRO8?=
 =?us-ascii?Q?lk3hIWVLRU/VwjLdBwKB/pgNQlBWAZ7EDarv4i5GN6yFcOlVNknQ2uKr6Y3d?=
 =?us-ascii?Q?t3/BuMj/N2YYjA6Qlg9wO6YyTsqf6MCbev88J9HwQr0JYnadGXMe8z5afITl?=
 =?us-ascii?Q?PCOcYrt3bG3PtPKtCHNKDTthIyQQQmSzjaa9tVWlK+iZm6c7vyO1PZBbqcee?=
 =?us-ascii?Q?LldKsCU8kjNrbD/rwzJTLYtN9A9lzVvAtwF45qxJKPD8VOcI1qk0HlyYR3SX?=
 =?us-ascii?Q?yJnUUA0+VE1XmjgzgyBHVD51CIhcdKqocHXap7NemEktbj8IklYhu8OpYeOB?=
 =?us-ascii?Q?E4Nk7bDmuNTu4x/Ndg8jTJXdkpIyE1dtAqwHfItIDhZtqueSj9AEJ8X9eHaJ?=
 =?us-ascii?Q?TUVhwzZ+RVgEN68sTZzJUi1lgW5iIUtGbCfZoos6fW0sjhWwqGGLshYRYoqo?=
 =?us-ascii?Q?tgnQE1SrzsLAND3hD7SkJL42QiiExlxON+7aRBJpvJ+t1ltpS4fxy+suXUWg?=
 =?us-ascii?Q?UOmUnpOKR4NvBMNf+0uAozf2TXXWnBk5ftTSILQahcS6sNpaIiW8d9Q3JX/b?=
 =?us-ascii?Q?fw/ozbm7T19alEhtoizsIiVW1Smk3XkJl+y4mTcJjP392b7ZWeBqpwcZSvR5?=
 =?us-ascii?Q?EbaVPBaS9aP4CEWHV6+lPpz+9fNVU69HfOwBq/2wyO8DxzDsP+7+C0pe5SLg?=
 =?us-ascii?Q?bJWlZjhVqsxKbBP4tFXpt+lYWZ+ElS0qjaFxOIHOWqRx2X5EM6oPKfy6MWA6?=
 =?us-ascii?Q?yl6D5rgJdM3BmeHnryZtkQ7J8xc57j5sJPKZ0sLm84y/hnW7bYShEs7IbQbo?=
 =?us-ascii?Q?+RS1rgL3erIrf9JblcVJT/o/ivvRrqYTSI2Juags4nYoviwd8wgjOFvEQybT?=
 =?us-ascii?Q?zmBgwAEzodqYFK7vOQMYLMRHa1O1koQiA5Ryixzxmy5dacLnLunp2OL9mqv2?=
 =?us-ascii?Q?DvHeKAwZJQAg34eQetP0hZOCI3Ynd0u3Ng=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0R1kFlOE4eOBOvWoO2E/YRPxzPrScPBjYN84xA1fBEw8PgrIhyQ2nGvM/Kll?=
 =?us-ascii?Q?n8y5DRhimPVLUwPqaafmLMhBiu7TxYeRjFAXwpxOaW7GGNqDHkb4z9xw3P3s?=
 =?us-ascii?Q?dT2eVKiOpvwRHrl+OUg4Fox/wPJ/cTLIeviKkGtCtI66j0x2VbXAtpZZ9GJT?=
 =?us-ascii?Q?3hK2JOgKrZI7TUl8tM2s6SJOjOAmyhgmsWTHfwezDUvZD+dlMgQl6eqQLoz8?=
 =?us-ascii?Q?x00q2ucC1Cim0Vs1qEP7AlPGWhCOZJUhHvQNgXyab+3cNYdV7GUhbOMKoOxu?=
 =?us-ascii?Q?A0YOdJzgu4E9U+tLgymysmcfxZwCy41PSsr0hFMhb6DY8JF5977z+vCHf/PK?=
 =?us-ascii?Q?jCY9gIyZUenyObEEmS13QJaSmza8n457bxydxwFzy0jaMW+cxpLPmE/IbzUF?=
 =?us-ascii?Q?dhhqYgwlGHW6Hwzn+pqJkd6cBVaGl9RMyQixI+XL4Fa/Igf7BH0z/7RuxUMc?=
 =?us-ascii?Q?ygXIWD+CPZJ7unshfcz+jQbFVP4VvDkVa0FVcWSP73NnErof0ZP7CuzfcT2j?=
 =?us-ascii?Q?I49c/nju4pkuTZivO27wWpEbNiHgEOyvd82TCvq9VcmT80Fi1hyLvmgFamCg?=
 =?us-ascii?Q?gDDrmyK1LFstu75Tei5sbw1czTxDWNH4q98PRIrmTXxHO4QKEX2LAMb0NQ96?=
 =?us-ascii?Q?LsK+7DQVOCrSZVFzxICWiwCKD71KBGhJ6IZV1/TqdxYIiXHG2SzPygIVU8uA?=
 =?us-ascii?Q?C8w5xUnM4Tnh/7SoVP92hfVlNCgWkMxHDmag2JVgUnlyNjmkeMu65SxeKIpq?=
 =?us-ascii?Q?yXIwX7iMJBPGhnL+3SC9twX1CW6grsa+legieGQTy+ED0zNSv3tVVZg4+YL3?=
 =?us-ascii?Q?LJv//A6ksOa/+Wv5b3GMOXj5KAI/SH5TW+jM6dPpST4G22WuRKm7Lu7Qh6+3?=
 =?us-ascii?Q?g2G/Epl1MirzlWMUsAG95K9hxeeVhwCo/SDvouxLvC3cW+mMVv9Pln5/o2Am?=
 =?us-ascii?Q?jbfkOFkaGRWQBfqBI9i5dQs2NgnkW6LJMOIcIOljH49nrLY3bxnG9Vv0DmKa?=
 =?us-ascii?Q?biYVGi9st2Rl4UNYyRxqxIbW5JUvY3lNgyXnvRb5vO5yutPzS6Dd/F5nUqHL?=
 =?us-ascii?Q?ir6kA3NE/90VZ0hZlZeosnFyzttJu+Ldwg6qlMWBJT2psGpXDIlGQ84+NJtG?=
 =?us-ascii?Q?dhc2Q28/ghrD5gECJugv1+vf/F3SDstL81pG79W0eDWl6eKgiS47V9EtxeqK?=
 =?us-ascii?Q?6GUbZOdgx9CLAfTc45irQp9y5z67bzYb3oU9N3vywEFx8gKUIPEtBQpPX5wY?=
 =?us-ascii?Q?XNQqCdJzQ1VpO32hZvAGpIAzAyLeVCOpZIs/lprNjBRxgGlCcAlppJUHxWBW?=
 =?us-ascii?Q?hOVI+ESD4YlpP7UkRPtTvTOUOoTC8g5+PUSVfHdFZ1cBQq/anxZ1iUBQZIzU?=
 =?us-ascii?Q?K6xe+VKtVfN8suz3dZxzqfk4hPb/CIAMiAVoJErIEJkYc04rKw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 604199c0-e6a2-43f3-a01b-08df5f8fca8c
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:25:30.5057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9507C739C

The one and only call site of this function passes NULL for
this parameter, so the branch where it is non-null is dead code.
Remove that branch and the parameter.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 kernel/locking/mutex.c | 25 ++++---------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..6ab235a825bf 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -198,15 +198,11 @@ static inline void __mutex_clear_flag(struct mutex *lock, unsigned long flag)
 }
 
 /*
- * Add @waiter to the @lock wait_list and set the FLAG_WAITERS flag if it's
- * the first waiter.
- *
- * When @pos, @waiter is added before the waiter indicated by @pos. Otherwise
- * @waiter will be added to the tail of the list.
+ * Add @waiter to the tail of the @lock wait_list and set the FLAG_WAITERS
+ * flag if it's the first waiter.
  */
 static void
-__mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter,
-		   struct mutex_waiter *pos)
+__mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
 	__must_hold(&lock->wait_lock)
 {
 	struct mutex_waiter *first = lock->first_waiter;
@@ -214,19 +210,6 @@ __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter,
 	hung_task_set_blocker(lock, BLOCKER_TYPE_MUTEX);
 	debug_mutex_add_waiter(lock, waiter, current);
 
-	if (pos) {
-		/*
-		 * Insert @waiter before @pos.
-		 */
-		list_add_tail(&waiter->list, &pos->list);
-		/*
-		 * If @pos == @first, then @waiter will be the new first.
-		 */
-		if (pos == first)
-			lock->first_waiter = waiter;
-		return;
-	}
-
 	if (first) {
 		list_add_tail(&waiter->list, &first->list);
 		return;
@@ -677,7 +660,7 @@ __mutex_lock_common(struct mutex *lock, unsigned int state, unsigned int subclas
 
 	if (!use_ww_ctx) {
 		/* add waiting tasks to the end of the waitqueue (FIFO): */
-		__mutex_add_waiter(lock, &waiter, NULL);
+		__mutex_add_waiter(lock, &waiter);
 	} else {
 		/*
 		 * Add in stamp order, waking up waiters that must kill
-- 
2.53.0

